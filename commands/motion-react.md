# Motion for React — Animation Skill

Add smooth, production-grade animations to a React project using the Motion library.

## Install

```bash
npm install motion
```

## Import

```javascript
import { motion, AnimatePresence, useScroll } from "motion/react"
```

## Core Patterns

### Basic animation
```jsx
<motion.div
  initial={{ opacity: 0, y: 20 }}
  animate={{ opacity: 1, y: 0 }}
  transition={{ duration: 0.4 }}
>
  Content
</motion.div>
```

### Hover / tap gestures
```jsx
<motion.button
  whileHover={{ scale: 1.05 }}
  whileTap={{ scale: 0.95 }}
>
  Click me
</motion.button>
```

### Exit animations (needs AnimatePresence)
```jsx
<AnimatePresence>
  {isVisible && (
    <motion.div
      key="box"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
    />
  )}
</AnimatePresence>
```

### Scroll-linked animation
```jsx
const { scrollYProgress } = useScroll()
<motion.div style={{ scaleX: scrollYProgress }} />
```

### Viewport trigger
```jsx
<motion.div
  initial={{ opacity: 0 }}
  whileInView={{ opacity: 1 }}
  viewport={{ once: true }}
/>
```

### Layout / shared element transition
```jsx
<motion.div layout layoutId="card" />
```

## Transition options

```jsx
transition={{ type: "spring", stiffness: 300, damping: 30 }}
transition={{ type: "tween", ease: "easeOut", duration: 0.3 }}
transition={{ delay: 0.2 }}
```

## Key props cheatsheet

| Prop | Purpose |
|------|---------|
| `animate` | Target state |
| `initial` | Starting state |
| `exit` | State on unmount |
| `whileHover` | Hover state |
| `whileTap` | Tap/click state |
| `whileInView` | Viewport entry |
| `layout` | Auto-detect layout changes |
| `layoutId` | Shared element between components |
| `transition` | Duration, easing, spring params |

## When to use Motion vs CSS

- **Motion**: gesture-driven, state-linked, exit animations, shared elements
- **CSS transitions**: simple hover-only, self-contained effects
