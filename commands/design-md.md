---
description: Read and apply DESIGN.md visual identity to UI work, or create one from scratch
argument-hint: [create | lint | apply] or leave empty to auto-detect
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

# DESIGN.md Skill

## What is DESIGN.md

DESIGN.md is a format by Google Labs for describing a visual identity to coding agents. It combines:
- **YAML front matter** — machine-readable design tokens (colors, typography, spacing, rounded, components)
- **Markdown body** — human-readable design rationale explaining *why* values exist

## My Behavior

### 1. Auto-detect DESIGN.md in the project
Always check if `DESIGN.md` exists in the current working directory or project root before doing any UI/design work.

```
Glob: DESIGN.md, */DESIGN.md
```

If found — read it and apply ALL tokens strictly when generating or editing UI code.

### 2. Apply tokens when building UI

When a DESIGN.md is present:
- Use **exact hex values** from `colors.*` — never invent new colors
- Use **exact font families and sizes** from `typography.*`
- Use **exact px/rem values** from `spacing.*` and `rounded.*`
- Use **component token groups** from `components.*` for buttons, inputs, cards, etc.
- Use **token references** `{colors.primary}` resolved to their actual values
- Follow the design rationale from prose sections (Overview, Colors, Typography, Layout, etc.)

### 3. Create DESIGN.md if asked

When the user asks to create a DESIGN.md (or if $ARGUMENTS contains "create"):

Generate a valid DESIGN.md with this structure:

```md
---
version: alpha
name: <Project Name>
description: <one-line brand description>
colors:
  primary: "#..."
  secondary: "#..."
  tertiary: "#..."
  neutral: "#..."
typography:
  h1:
    fontFamily: ...
    fontSize: ...
    fontWeight: ...
  body-md:
    fontFamily: ...
    fontSize: 1rem
  label-caps:
    fontFamily: ...
    fontSize: 0.75rem
rounded:
  sm: 4px
  md: 8px
  lg: 16px
spacing:
  sm: 8px
  md: 16px
  lg: 32px
components:
  button-primary:
    backgroundColor: "{colors.tertiary}"
    textColor: "#ffffff"
    rounded: "{rounded.sm}"
    padding: 12px 24px
  button-primary-hover:
    backgroundColor: "{colors.secondary}"
---

## Overview

<Brand personality and visual direction>

## Colors

<Explain each color's role and emotion>

## Typography

<Explain font choices and hierarchy>

## Layout

<Spacing system and grid rationale>

## Components

<Key component behavior and rules>
```

### 4. Lint DESIGN.md if asked

When $ARGUMENTS contains "lint" or user asks to validate:

```bash
npx @google/design.md lint DESIGN.md
```

Report findings grouped by severity: errors → warnings → info.

### 5. Token schema reference

| Type | Format | Example |
|------|--------|---------|
| Color | `#` + hex (sRGB) | `"#1A1C1E"` |
| Dimension | number + unit | `48px`, `1rem` |
| Token Reference | `{path.to.token}` | `{colors.primary}` |
| Typography | object | `fontFamily`, `fontSize`, `fontWeight`, `lineHeight` |

Valid component properties: `backgroundColor`, `textColor`, `typography`, `rounded`, `padding`, `size`, `height`, `width`.

## Current Task

$ARGUMENTS

If no arguments — read the project's DESIGN.md (if exists) and confirm which tokens are active. If no DESIGN.md found, offer to create one.
