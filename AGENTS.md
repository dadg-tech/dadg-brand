# Repository guidance

- Keep code, comments, and documentation in English.
- Treat `tokens.json`, `catalog.json`, and `icons/*.svg` as the source of truth for DADG Loose Ink.
- After editing `tokens.json` or `catalog.json`, run `npm run build` so `loose-ink.css` and `Sources/DADGBrand/Resources/` stay in sync.
- Run `./scripts/check.sh` before submitting changes.
