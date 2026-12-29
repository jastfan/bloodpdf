#!/usr/bin/env sh
set -eu

VERSION="${BLOODPDF_VERSION:-v0.1.0}"
INSTALL_DIR="${BLOODPDF_INSTALL_DIR:-$HOME/.local/bin}"
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"

case "$OS" in
  linux) ASSET="bloodpdf-linux-x86_64" ;;
  darwin) ASSET="bloodpdf-macos-${ARCH}" ;;
  *) echo "Unsupported OS: $OS (use install.ps1 on Windows)" >&2; exit 1 ;;
esac

mkdir -p "$INSTALL_DIR"
URL="https://github.com/jastfan/bloodpdf/releases/download/${VERSION}/${ASSET}"
echo "Downloading ${URL} -> ${INSTALL_DIR}/bloodpdf"
curl -fsSL "$URL" -o "${INSTALL_DIR}/bloodpdf"
chmod +x "${INSTALL_DIR}/bloodpdf"
echo "Installed: ${INSTALL_DIR}/bloodpdf"
echo "Try: bloodpdf help"
