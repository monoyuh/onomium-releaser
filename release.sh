#!/usr/bin/env bash
# Upload a built ROM zip to GitHub Releases under monoyuh/OnomiumROM.
set -euo pipefail
zip="${1:?usage: release.sh <rom.zip> [tag]}"
tag="${2:-onomium-$(date +%Y%m%d-%H%M)}"
gh release create "$tag" "$zip" --repo monoyuh/OnomiumROM \
  --title "$tag" --notes "OnomiumROM automated build $tag"
