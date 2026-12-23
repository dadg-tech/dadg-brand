# DADG · Loose Ink

The family starts with [portrait B](icons/dadg.svg). Each product gets one tool or gesture. Keep the uneven ears, heavy eyebrows and crooked muzzle. The face should still look impatient.

[UI study](study.html) · [Design brief](design.md) · [Palette](catalog.json) · [UI tokens](tokens.json)

Open the HTML study locally to try color, elevation and feedback. It uses illustrative data. Use the shared blue action and its paired text color in each supported theme. Keep the tile color for product identity. Preserve native controls, high contrast preferences, and reading surfaces.

Run `node export.mjs` to rebuild [the CSS variables](loose-ink.css) from the JSON source. Run `node export.mjs --check` to check contrast and catch a stale export. The default follows the system theme. Set `data-dadg-theme="dark"` or `"light"` on the document element to override it. Native apps can map the same roles to platform colors without a runtime dependency.

## Drawing an icon

1. Copy the closest SVG. Use a full-bleed 400 × 400 view box and leave corner clipping to the platform.
2. Keep the ink at `#092F43`. Use `#FFF8E5` for the inside of a prop. Choose a light tile from the catalog. Check the silhouette in monochrome.
3. Draw one distinctive object with slightly irregular edges and roughly 10–14 units of stroke. Keep both nostrils and at least one eye clear. Avoid lettering and corner badges.
4. Inspect at 24, 40 and 128 px. Center the foreground inside a circular crop for avatars. Keep the background full bleed. For maskable web icons, check the silhouette inside a centered 160-unit radius.
5. Add the source to `icons/` and its label and tile to `catalog.json`. Export locally into each app's asset pipeline. Keep menu bar template glyphs separate.

## Product catalog

| Icon | Product | Tile | Icon | Product | Tile |
|---|---|---|---|---|---|
| <img src="icons/handy.svg" width="56" alt=""> | [Handy](icons/handy.svg) | `#A3DFEF` | <img src="icons/shotsnap.svg" width="56" alt=""> | [ShotSnap](icons/shotsnap.svg) | `#FFBF97` |
| <img src="icons/check-in.svg" width="56" alt=""> | [Check-in](icons/check-in.svg) | `#FFE28A` | <img src="icons/vpn-tripper.svg" width="56" alt=""> | [VPN Tripper](icons/vpn-tripper.svg) | `#C4B6F5` |
| <img src="icons/dadg-id.svg" width="56" alt=""> | [DADG ID](icons/dadg-id.svg) | `#9FE0C8` | <img src="icons/poster.svg" width="56" alt=""> | [Check-in Poster](icons/poster.svg) | `#FFA7AA` |
| <img src="icons/local-kb.svg" width="56" alt=""> | [Local KB](icons/local-kb.svg) | `#F3D9AF` | <img src="icons/stack-run.svg" width="56" alt=""> | [Stack Run](icons/stack-run.svg) | `#B8DF91` |
| <img src="icons/support.svg" width="56" alt=""> | [Support](icons/support.svg) | `#F7BBD8` | <img src="icons/dadg.svg" width="56" alt=""> | [DADG](icons/dadg.svg) | `#A4DDEC` |
| <img src="icons/skazka.svg" width="56" alt=""> | [Сказка обо мне](icons/skazka.svg) | `#E4C8FB` | <img src="icons/local-llm-bar.svg" width="56" alt=""> | [LocalLLMBar](icons/local-llm-bar.svg) | `#B9D5FF` |
| <img src="icons/kb-studio.svg" width="56" alt=""> | [KB Studio](icons/kb-studio.svg) | `#94DBD2` | <img src="icons/kb-voice.svg" width="56" alt=""> | [KB Voice](icons/kb-voice.svg) | `#A6DAFE` |
| <img src="icons/kb-drift-check.svg" width="56" alt=""> | [KB Drift](icons/kb-drift-check.svg) | `#F3BB8D` | <img src="icons/kb-digest.svg" width="56" alt=""> | [KB Digest](icons/kb-digest.svg) | `#F5D695` |
| <img src="icons/ai-usage-report.svg" width="56" alt=""> | [AI Usage](icons/ai-usage-report.svg) | `#F4B5CA` | <img src="icons/sync-harnesses.svg" width="56" alt=""> | [Sync Harnesses](icons/sync-harnesses.svg) | `#B8C2F0` |
| <img src="icons/arch-atlas.svg" width="56" alt=""> | [Arch Atlas](icons/arch-atlas.svg) | `#AACAE6` | <img src="icons/hermes.svg" width="56" alt=""> | [Hermes](icons/hermes.svg) | `#FBBA89` |
| <img src="icons/glasshouse.svg" width="56" alt=""> | [Glasshouse](icons/glasshouse.svg) | `#C3E6E3` | <img src="icons/basket.svg" width="56" alt=""> | [Корзина](icons/basket.svg) | `#C6E697` |
| <img src="icons/deploy.svg" width="56" alt=""> | [Deploy](icons/deploy.svg) | `#B4B1F0` | <img src="icons/checkin-mcp.svg" width="56" alt=""> | [Check-in MCP](icons/checkin-mcp.svg) | `#FCD294` |
| <img src="icons/meowair.svg" width="56" alt=""> | [MeowAir](icons/meowair.svg) | `#C4B6F5` |  | |  |

## Shared marks

- Check-in web, Apple and garage surfaces use Check-in. The read-only connector uses Check-in MCP.
- Handy RU MLX inherits Handy. The MeowAir site and its docs share MeowAir. The VPN bot uses VPN Tripper.
- The grocery plugin and Lenta connector share the basket. Support and Poster use separate marks.
- The DADG portal and organization materials use the plain portrait. Deployment tooling uses Deploy.
- CLI and integration icons are for launchers, catalogs and documentation. Keep terminal output plain.
- Hermes and Glasshouse are optional marks for DADG builds. Preserve upstream identity in third-party distributions.
