#!/usr/bin/env bash
# ============================================================================
# export-cad.sh — Batch export OpenSCAD (.scad) files to DXF, SVG, and PNG renders
# Usage:
#   ./scripts/export-cad.sh
#
# Convention:
#   - cad/cnc_*.scad -> exports/dxf/<name>.dxf (with -D export_2d=true)
#                       and exports/svg/<name>.svg (with -D export_2d=true)
# ============================================================================
set -euo pipefail

CAD_DIR="${1:-cad}"
OUT_DXF="exports/dxf"
OUT_SVG="exports/svg"
OUT_STL="exports/stl"

if ! command -v openscad >/dev/null 2>&1; then
  echo "Error: 'openscad' CLI not found on PATH." >&2
  exit 1
fi

mkdir -p "$OUT_DXF" "$OUT_SVG" "$OUT_STL"

shopt -s nullglob
found=0

for scad in "$CAD_DIR"/print_*.scad; do
  found=1
  base="$(basename "${scad%.scad}")"
  echo "[3D Print -> STL] $scad -> $OUT_STL/$base.stl"
  openscad --hardwarnings -o "$OUT_STL/$base.stl" "$scad"
done

for scad in "$CAD_DIR"/cnc_*.scad; do
  base="$(basename "${scad%.scad}")"
  [[ "$base" == "cnc_helpers" ]] && continue
  found=1
  echo "[CNC 2D -> DXF]   $scad -> $OUT_DXF/$base.dxf"
  openscad --hardwarnings -D "export_2d=true" -o "$OUT_DXF/$base.dxf" "$scad"
  echo "[CNC 2D -> SVG]   $scad -> $OUT_SVG/$base.svg"
  openscad --hardwarnings -D "export_2d=true" -o "$OUT_SVG/$base.svg" "$scad"
done

if [[ "$found" -eq 0 ]]; then
  echo "No '$CAD_DIR/print_*.scad' or '$CAD_DIR/cnc_*.scad' files found yet."
fi
