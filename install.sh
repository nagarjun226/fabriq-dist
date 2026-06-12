#!/usr/bin/env sh
# Install the fabriq CLI:
#   curl -fsSL https://raw.githubusercontent.com/nagarjun226/fabriq-dist/main/install.sh | sh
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
TAG="$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest"   | sed -n 's/.*"tag_name"[^"]*"\([^"]*\)".*/\1/p' | head -1)"
[ -n "$TAG" ] || { echo "could not determine latest release of $REPO" >&2; exit 1; }
VER="${TAG#v}"
BIN="fabriq-$VER-$OS-$ARCH"
BASE="https://github.com/$REPO/releases/download/$TAG"
TMPDIR_DL="$(mktemp -d)"
trap 'rm -rf "$TMPDIR_DL"' EXIT
echo "downloading fabriq $TAG ($OS/$ARCH)"
curl -fsSL "$BASE/$BIN" -o "$TMPDIR_DL/$BIN"
curl -fsSL "$BASE/SHA256SUMS-$VER.txt" -o "$TMPDIR_DL/SHA256SUMS.txt"
# Verify the binary against the published checksums before installing.
WANT="$(grep " $BIN\$" "$TMPDIR_DL/SHA256SUMS.txt" | cut -d' ' -f1)"
[ -n "$WANT" ] || { echo "no checksum for $BIN in SHA256SUMS" >&2; exit 1; }
if command -v sha256sum >/dev/null 2>&1; then
  GOT="$(sha256sum "$TMPDIR_DL/$BIN" | cut -d' ' -f1)"
else
  GOT="$(shasum -a 256 "$TMPDIR_DL/$BIN" | cut -d' ' -f1)"
fi
[ "$GOT" = "$WANT" ] || { echo "checksum mismatch for $BIN" >&2; exit 1; }
chmod +x "$TMPDIR_DL/$BIN"
DEST="${FABRIQ_INSTALL_DIR:-/usr/local/bin}"
echo "installing to $DEST/fabriq"
if [ -w "$DEST" ]; then
  mv "$TMPDIR_DL/$BIN" "$DEST/fabriq"
else
  sudo mv "$TMPDIR_DL/$BIN" "$DEST/fabriq"
fi
echo "done: $("$DEST"/fabriq version)"
