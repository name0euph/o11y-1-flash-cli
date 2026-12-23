#!/bin/sh
set -eu

tool=$1
platform="$(go env GOHOSTOS)-$(go env GOHOSTARCH)"
case "$tool-$platform" in
    golangci-lint-linux-amd64)  sha=9bb2f6f4a1d527a30f4dbf185efcb6435e86578f3bef62eb0a476467ca15e758 ;;
    golangci-lint-linux-arm64)  sha=528fd13315d32c624407cbd1f8e0193cbb469c3911ff5c998fbc5a40091e1066 ;;
    golangci-lint-darwin-amd64) sha=7710ab59de86192b35ec8426689c2f872a76ee4bd9bb32d1b5250a46bcdbe073 ;;
    golangci-lint-darwin-arm64) sha=8f3104e0d219eab74e020263cc3b7a19f5b8868bbf4778ccce2eaaa86bfe5bcf ;;
    goreleaser-linux-amd64)  sha=64e922d54505a8ac65e01b8d494833092c28310c49f4601a41a9d5bc7cda8553 ;;
    goreleaser-linux-arm64)  sha=afd3adc9721a82a754d79bb0f5e9c985dd763e76b08fa055fcca4e3630585672 ;;
    goreleaser-darwin-amd64) sha=fa7a72b3d16ecedace04b1dbdf0a339ea75c817eb036b3701e4476a0c67b8942 ;;
    goreleaser-darwin-arm64) sha=30d38311cc19305a727cba6f2ead250202d9e8842b26ff84d73b4a047e0d62fe ;;
    *) echo "Unsupported tool or platform: $tool-$platform" >&2; exit 1 ;;
esac

case "$tool" in
    golangci-lint)
        version=2.16.0
        repo=golangci/golangci-lint
        archive="$tool-$version-$platform"
        binary="$archive/$tool"
        ;;
    goreleaser)
        version=2.20.7
        repo=goreleaser/goreleaser
        target=$(echo "$platform" | sed 's/linux-/Linux_/;s/darwin-/Darwin_/;s/amd64/x86_64/')
        archive="goreleaser_$target"
        binary=goreleaser
        ;;
esac
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL --retry 2 "https://github.com/$repo/releases/download/v$version/$archive.tar.gz" -o "$tmp/tool.tar.gz"
cd "$tmp"
if command -v sha256sum >/dev/null; then
    echo "$sha  tool.tar.gz" | sha256sum -c -
else
    echo "$sha  tool.tar.gz" | shasum -a 256 -c -
fi
tar -xzf tool.tar.gz "$binary"
mkdir -p "$GOBIN"
install -m 755 "$binary" "$GOBIN/$tool"
