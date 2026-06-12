#!/usr/bin/env sh
# Install the fabriq CLI: curl -fsSL https://raw.githubusercontent.com/nagarjun226/fabriq-dist/main/install.sh | sh
set -eu
REPO="nagarjun226/fabriq-dist"
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"
case "$ARCH" in
  x86_64) ARCH=amd64 ;;
  aarch64 | arm64) ARCH=arm64 ;;
  *) echo "unsupported arch: $ARCH" >&2; exit 1 ;;
esac
case "$OS" in darwin | linux) ;; *) echo "unsupported OS: $OS" >&2; exit 1 ;; esac
TAG="$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | grep '"tag_name"' | head -1 | cut -d'"' -f4)"
VER="${TAG#v}"
URL="https://github.com/$REPO/releases/download/$TAG/fabriq-$VER-$OS-$ARCH"
DEST="${FABRIQ_INSTALL_DIR:-/usr/local/bin}"
echo "installing fabriq $TAG ($OS/$ARCH) to $DEST/fabriq"
TMP="$(mktemp)"
curl -fsSL "$URL" -o "$TMP"
chmod +x "$TMP"
if [ -w "$DEST" ]; then mv "$TMP" "$DEST/fabriq"; else sudo mv "$TMP" "$DEST/fabriq"; fi
echo "done: $("$DEST"/fabriq version)"
