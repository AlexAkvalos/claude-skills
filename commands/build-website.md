# Build Professional Website

Build a professional animated website using Claude Code + Motion + 21st.dev components.

## Stack

- **Claude Code** — AI coding agent (already running)
- **Motion** — smooth 120fps animations (`npm install motion`)
- **21st.dev** — premium pre-built UI components
- **React** — component framework

## Setup Steps

### 1. Create React project (if needed)
```bash
npx create-next-app@latest my-site --typescript --tailwind --app
cd my-site
```

### 2. Install Motion
```bash
npm install motion
```

### 3. Add 21st.dev components
Go to https://21st.dev, copy their integration command, paste it here.

## Prompt Template for Claude Code

When building the site, tell Claude Code:

> "Build a professional landing page with:
> - Hero section with animated headline (Motion fade-in + slide-up)
> - Features section with scroll-triggered cards (whileInView)
> - Smooth page transitions (AnimatePresence)
> - Hover effects on buttons and cards (whileHover, whileTap)
> - Use 21st.dev components where possible"

## Animation Patterns to Include

```jsx
// Hero headline entrance
<motion.h1
  initial={{ opacity: 0, y: 40 }}
  animate={{ opacity: 1, y: 0 }}
  transition={{ duration: 0.6, ease: "easeOut" }}
>

// Feature cards on scroll
<motion.div
  initial={{ opacity: 0, y: 30 }}
  whileInView={{ opacity: 1, y: 0 }}
  viewport={{ once: true }}
  transition={{ delay: index * 0.1 }}
>

// CTA button
<motion.button whileHover={{ scale: 1.05 }} whileTap={{ scale: 0.95 }}>
```

## Hosting (free options)

- **Vercel**: `npx vercel` — recommended for Next.js
- **Netlify**: drag & drop build folder
- **GitHub Pages**: for static sites
