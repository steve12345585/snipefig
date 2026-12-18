# SnipeFig app icon

A **metallic "SP" monogram** (dark brushed-metal "S", green "P") with the **Snipe scope
emblem** — a ring containing a targeting reticle — set below and right. Raster masters in
`logo-assets-export`; the SVGs here are vector-traced from the raster masters.

## Palette

| Colour | Used for |
|---|---|
| Brushed dark metal | the "S" and the scope ring |
| Green | the "P" and the reticle |
| Transparent | the field (packaging pads it onto each platform's icon grid) |

## Provenance

The owner's original artwork for the Snipe suite. License: see `LICENSE.txt`. The previous
PhotoCraft fox artwork (engraved kitsune on a blue tile, also the owner's) survives only in the
`snipefig-nightly-*` files pending a re-render against the new masters.

## Files

- `snipefig.svg`: canonical master (raster-embedded interim).
- `snipefig-small.svg`: smaller variant; also the hicolor scalable icon.
- `snipefig-1024.png`: 1024 px render.
- `snipefig-macos-512.png`: art at ~83% of a 512 transparent canvas for macOS.
- `snipefig.icns`: macOS bundle icon (`CFBundleIconFile`).
- `snipefig.ico`: Windows icon, 16–256 px, embedded in the `.exe` by `apps/snipefig/build.rs`.
- `hicolor/<size>/apps/com.snipebrowser.snipefig.png` (16–512) and `hicolor/scalable/...svg`:
  Linux icon theme.

The app also sets the window icon and Wayland app ID at runtime (`apps/snipefig/src/app_icon.rs`,
`main.rs`). On Windows the taskbar shows the icon of the Start Menu shortcut that launches the
exe, so the MSI's `<Icon Id>` keeps the `.exe` extension (ICE50); `app_icon.rs` documents the
details and tests the `.ico` sizes and the WiX icon references.

## Regenerate

Replace `snipefig.svg` (and `snipefig-small.svg`), then run `packaging/icons.sh`. It needs
`resvg`, plus `iconutil` on macOS; the `.ico` is packed by `cargo xtask ico`.

## Nightly channel

The nightly derivatives (`snipefig-nightly-*`) still carry the pre-rebrand fox artwork and
need a re-render against the new masters; `nightly-provenance.json` records the old recipe.
