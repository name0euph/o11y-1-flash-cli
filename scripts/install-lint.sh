#!/bin/sh
set -eu

version=2.16.0
platform="$(go env GOHOSTOS)-$(go env GOHOSTARCH)"
case "$platform" in
    linux-amd64)  sha=9bb2f6f4a1d527a30f4dbf185efcb6435e86578f3bef62eb0a476467ca15e758 ;;
    linux-arm64)  sha=528fd13315d32c624407cbd1f8e0193cbb469c3911ff5c998fbc5a40091e1066 ;;
    darwin-amd64) sha=7710ab59de86192b35ec8426689c2f872a76ee4bd9bb32d1b5250a46bcdbe073 ;;
    darwin-arm64) sha=8f3104e0d219eab74e020263cc3b7a19f5b8868bbf4778ccce2eaaa86bfe5bcf ;;
    *) echo "Unsupported platform: $platform" >&2; exit 1 ;;
esac

archive="golangci-lint-$version-$platform"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL --retry 2 "https://github.com/golangci/golangci-lint/releases/download/v$version/$archive.tar.gz" -o "$tmp/lint.tar.gz"
cd "$tmp"
if command -v sha256sum >/dev/null; then
    echo "$sha  lint.tar.gz" | sha256sum -c -
else
    echo "$sha  lint.tar.gz" | shasum -a 256 -c -
fi
tar -xzf lint.tar.gz "$archive/golangci-lint"
mkdir -p "$GOBIN"
install -m 755 "$archive/golangci-lint" "$GOBIN/golangci-lint"
