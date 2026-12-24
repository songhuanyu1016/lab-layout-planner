#!/bin/bash
# Build LabLayoutPlanner.app for macOS using PyInstaller
# Usage: ./build_app.sh
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== Building Lab Layout Planner ==="

# Clean previous builds
rm -rf build dist LabLayoutPlanner.spec

# Find cadquery-ocp shared libraries (needed for STP conversion)
OCP_PATH=$(python3 -c "import OCP; import os; print(os.path.dirname(OCP.__file__))" 2>/dev/null || echo "")

HIDDEN_IMPORTS="--hidden-import=cadquery --hidden-import=OCP --hidden-import=scipy.spatial"
EXCLUDES="--exclude-module PyQt6 --exclude-module PySide6 --exclude-module PySide2 --exclude-module tkinter"

# Build with PyInstaller
pyinstaller \
    --name "LabLayoutPlanner" \
    --windowed \
    --noconfirm \
    --clean \
    --add-data "Library:Library" \
    $HIDDEN_IMPORTS \
    $EXCLUDES \
    --osx-bundle-identifier "io.github.lablayoutplanner" \
    --collect-all cadquery \
    --collect-all OCP \
    lab_layout.py

# Copy Library folder to Resources (for standalone use)
if [ -d "dist/LabLayoutPlanner.app/Contents/Resources/Library" ]; then
    echo "Library already bundled"
else
    cp -r Library "dist/LabLayoutPlanner.app/Contents/Resources/"
fi

echo ""
echo "=== Build Complete ==="
echo "App: dist/LabLayoutPlanner.app"
echo ""
echo "To install: drag dist/LabLayoutPlanner.app to /Applications"
echo "To distribute: zip it with:"
echo "  cd dist && zip -r LabLayoutPlanner.zip LabLayoutPlanner.app"
