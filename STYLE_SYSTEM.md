# Style System Policy

## Goal
Keep all simulations visually consistent.

## Rules
1. Default to dark theme.
2. Use light theme only when explicitly requested.
3. Keep simulation-specific overrides minimal.
4. Keep typography and color tokens from selected theme.
5. Keep responsive behavior for desktop and mobile.

## Include pattern
Add one shared CSS link in `<head>`, then optional local overrides below it.

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/YOUR_ORG_OR_USER/shared-simulation-style-system@main/themes/dark-refraction-theme.css" />
<link rel="stylesheet" href="./styles-local-overrides.css" />
```
