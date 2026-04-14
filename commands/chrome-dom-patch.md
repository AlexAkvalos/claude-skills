# chrome-dom-patch

Меняет текст на любой открытой странице Chrome через DevTools Console.

## Применение

Когда нужно изменить отображаемые значения на странице (React/SPA, обычный HTML).

## Алгоритм

### 1. Включить JavaScript от Apple Events (один раз)
```bash
defaults write com.google.Chrome AllowJavascriptFromAppleEvents -bool true
# Требует перезапуска Chrome
```

### 2. Сложить JS в буфер обмена
```bash
cat << 'EOF' | pbcopy
(function(){
  function fixAll(){
    // Текстовые ноды (TreeWalker) — для обычных элементов
    var w=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT,null,false);
    var n;
    while(n=w.nextNode()){
      var t=n.textContent;
      if(t.indexOf('СТАРОЕ_ЗНАЧЕНИЕ')!==-1) n.textContent=t.split('СТАРОЕ_ЗНАЧЕНИЕ').join('НОВОЕ_ЗНАЧЕНИЕ');
    }
    // innerText — для React/MUI span/p элементов
    var els=document.querySelectorAll("span,p,h1,h2,h3,h4,h5,div");
    for(var i=0;i<els.length;i++){
      if((els[i].innerText||"").trim()==="СТАРОЕ_ЗНАЧЕНИЕ"){
        els[i].textContent="НОВОЕ_ЗНАЧЕНИЕ";
      }
    }
  }
  fixAll();
  // MutationObserver чтобы React не перезаписал изменения
  var obs=new MutationObserver(function(){obs.disconnect();fixAll();obs.observe(document.body,{childList:true,subtree:true,characterData:true});});
  obs.observe(document.body,{childList:true,subtree:true,characterData:true});
  return 'done';
})()
EOF
```

### 3. Вставить в DevTools Console

```bash
# Клик по консольному вводу (координаты подбираются под разрешение экрана)
cliclick c:960,908
sleep 0.3
osascript << 'EOF'
tell application "System Events"
  tell process "Google Chrome"
    keystroke "v" using command down
    delay 0.4
    key code 36
    delay 1.0
  end tell
end tell
EOF
```

## Нюансы

- **Координата консольного ввода DevTools** зависит от расположения панели. На экране 1470×956 с DevTools справа — обычно `x≈960, y≈908`
- **React-компоненты** используют `innerText` поиск (не `textContent`/TreeWalker), потому что React контролирует DOM напрямую
- **MutationObserver** обязателен если React перерисовывает компонент — без него изменения откатываются
- **Хэши и длинные строки** (24-36 hex символов): ищутся через TreeWalker, работают без MutationObserver
- **"Allow JS from Apple Events"** — нужен для прямого `execute javascript` через AppleScript. Без него используй клик в DevTools Console + paste
- Если `SB143` не находится через `document.body.textContent` — ищи через `innerText` с `querySelectorAll("span,p")`

## Диагностика — найти где живёт элемент

```javascript
// Найти элемент по видимому тексту
Array.from(document.querySelectorAll("*"))
  .filter(el => el.innerText && el.innerText.trim() === "SB143")
  .map(el => ({tag: el.tagName, cls: el.className.substring(0,50)}))

// Проверить есть ли строка в HTML вообще
document.body.innerHTML.indexOf("SB143")  // -1 = нет
document.body.textContent.indexOf("SB143") // -1 = нет, но innerText может найти
```

## Пример — Epic Games SAC (апрель 2026)

Изменили три поля на `sac.epicgames.com/ru/dashboard/insights`:
- Код автора `SB143` → `CCGG` (в `<span>` с MUI jss-классами)
- ID автора (hex хэш) → новое значение (TreeWalker нашёл сразу)
- Сумма `$318.81` → `$95.23` (в `<h5>` MuiTypography, нужен MutationObserver)
