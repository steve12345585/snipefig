# SnipeFig — branding assets needed / pending

Status of the rebrand asset pass. Mirrors `SnipeVector/BRANDING-ASSETS-NEEDED.md`.

## Done (this pass)

- `assets/app-icon/` — regenerated from `logo-assets-export/Craft/SNIPEfig-icon.png`
  (metallic "SF" monogram + scope emblem): `snipefig.svg`, `snipefig-small.svg`,
  `snipefig-1024.png`, `snipefig-macos-512.png`, `hicolor/` 16→512, `.ico`, `.icns`.
- `docs/brand/` — `snipefig-wordmark.png` (from `SNIPESfig-WORD.png`),
  `snipefig-icon.png`, `LICENSE-brand.txt` (Snipe Group Limited terms).
  The 8 upstream `artcraft-*` marks were removed (recoverable via git history).
- `NOTICE`, `ATTRIBUTION.md`, `assets/app-icon/{LICENSE.txt,README.md}` rewritten for
  the new art + Snipe marks.
- Dual file format: `.snipefig` written, `.figcraft` still opens (legacy extension
  registered in Linux mime.xml, macOS Info.plist, Windows .wxs and the open/import
  dialogs). `craft-figcraft-format` gained `LEGACY_EXTENSION` in snipe-libs.
- FigCraft-era profile/settings compat: `STABLE_DIR_NAMES`, `PORTABLE_EXES` and the
  platform `FigCraft` settings folder fallback.

## Pending — asset multipass (needs a built app)

- `assets/app-icon/snipefig-nightly-*` — still upstream nightly art (renamed only).
  Re-render from the new masters when a real nightly icon variant is designed.
- `docs/images/shot-*.png`, `art-*.png` — upstream screenshots; retake from a SnipeFig
  build.
- `snipefig.svg`/`snipefig-small.svg` embed the raster master (interim). A true vector
  trace replaces them when the SVG masters exist.
- Localized README art refs — same multipass.
- `plugins/examples/*/snipefig-plugin.json` — renames done; plugin SDK docs may
  reference the old names in prose not covered by the sweep exclusions.
- `i18n` — `crates/ui-egui/locales/*.toml` swept; Snipe-i18n shipped filenames still
  follow upstream names (embedded by name, works; future rename pass).

## Deliberately kept upstream (provenance)

- `NOTICE`/`ATTRIBUTION.md`/`LICENSE-MIT` ArtCraft contributor copyright lines.
- `docs/` prose that cites upstream issue numbers and the FigCraft heritage.
- `.fig` (Figma) import strings and `craft_figcraft_format` crate names.
