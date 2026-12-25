#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${ROOT_DIR}/build"
INSTALL_DIR="${HOME}/.local/lib/omarchy-hyprland-titlebars"

cmake -S "${ROOT_DIR}" -B "${BUILD_DIR}" -DCMAKE_BUILD_TYPE=Release
cmake --build "${BUILD_DIR}" -j"$(nproc)"

mkdir -p "${INSTALL_DIR}"
if command -v hyprctl >/dev/null 2>&1; then
  hyprctl plugin unload "${INSTALL_DIR}/titlebars.so" >/dev/null 2>&1 || true
fi
cp "${BUILD_DIR}/titlebars.so" "${INSTALL_DIR}/titlebars.so.new"
mv -f "${INSTALL_DIR}/titlebars.so.new" "${INSTALL_DIR}/titlebars.so"

echo "Installed ${INSTALL_DIR}/titlebars.so"
if command -v hyprctl >/dev/null 2>&1; then
  hyprctl reload >/dev/null 2>&1 || true
fi
