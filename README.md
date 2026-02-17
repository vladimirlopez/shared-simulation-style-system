# Shared Simulation Style System

One place for all AI tools (Codex, Claude, Copilot, Gemini) to get your simulation style rules.

## Default rule

- Use **dark** theme by default.
- Use **light** theme only when requested.

## Theme files

- `themes/dark-refraction-theme.css`
- `themes/light-half-atwood-theme.css`

## CDN links (after this repo is on GitHub)

Dark:

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/YOUR_ORG_OR_USER/shared-simulation-style-system@main/themes/dark-refraction-theme.css" />
```

Light:

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/YOUR_ORG_OR_USER/shared-simulation-style-system@main/themes/light-half-atwood-theme.css" />
```

## AI instruction files

- Codex: `adapters/AGENTS.md`
- Claude: `adapters/CLAUDE.md`
- Copilot: `.github/copilot-instructions.md`
- Gemini: `adapters/GEMINI.md`

## Quick apply in any repo

```bash
bash scripts/apply-theme-link.sh /path/to/index.html dark YOUR_ORG_OR_USER
```

```bash
bash scripts/apply-theme-link.sh /path/to/index.html light YOUR_ORG_OR_USER
```
