# Lab Layout Planner

A desktop application for planning optical table layouts in laser labs. Import CAD components from STEP files with actual 2D silhouette projections, arrange them on tables, and save/load layouts.

**[Download latest release](https://github.com/songhuanyu1016/lab-layout-planner/releases)** (macOS & Windows)

## Features

- **Import STEP files** — Convert `.stp` files to component library files (`.comp.json`) with solid 2D silhouette projections from XY/XZ/YZ views
- **Component Library** — Organize components by category; double-click to place
- **Beam Path Drawing** — Draw laser beam routes with start/end diameter (divergence support)
- **Interactive Canvas** — Drag, rotate, flip, lock/unlock, recolor components
- **Smart Measure** — Click two points to create dimension annotations
- **Set Distance** — Click two edges to set exact edge-to-edge spacing
- **Undo/Redo** — Full undo stack for moves, rotations, add/remove
- **Layer Order Panel** — Reorder component z-depth
- **Dark/Light Theme** — Toggle between dark and light UI
- **Export PNG** — Save layout as high-resolution image
- **Rulers** — Inch/foot rulers along edges
- **Mac Friendly** — Trackpad zoom, Ctrl+click for right-click, pan on empty canvas

## Installation

### Pre-built app (no Python needed)

Download from [Releases](https://github.com/songhuanyu1016/lab-layout-planner/releases) — macOS `.app` and Windows `.exe`.

### From source

```bash
pip install PyQt5 numpy scipy cadquery
python lab_layout.py
```

### Convert STEP files to components

```bash
python lab_layout.py --convert input.stp Library/output.comp.json 5.0 mm
```

### Build the app yourself

```bash
# macOS
./build_mac.sh

# Windows
build_exe.bat
```

## Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `R` / `Shift+R` | Rotate 90° CW / CCW |
| `Alt+Scroll` | Free rotate selected |
| `L` | Lock/Unlock selected |
| `M` | Measure tool |
| `B` | Beam path tool |
| `Shift+Drag` | Free drag (bypass grid snap) |
| `Ctrl+Click` | Right-click (Mac trackpad) |
| `Arrow keys` | Nudge selected (grid size) |
| `Shift+Arrow` | Fine nudge (1") |
| `Ctrl+D` | Duplicate selected |
| `Ctrl+C/V` | Copy/Paste |
| `Ctrl+A` | Select all |
| `Ctrl+Z` | Undo |
| `Ctrl+Shift+Z` | Redo |
| `Ctrl+=/-` | Zoom in/out |
| `Ctrl+0` | Zoom to fit |
| `Space+Drag` | Pan |
| `Escape` | Deselect / exit tool |
| `Delete` | Remove selected |

## Component Library

Place `.comp.json` files in the `Library/` folder next to the app. They appear automatically in the Component Library panel. Right-click to organize into categories.

## License

MIT
