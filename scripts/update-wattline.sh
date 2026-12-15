#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo=markuskreitzer/wattline
tag=${1:-$(gh release view --repo "$repo" --json tagName --jq .tagName)}
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || exit 1
version=${tag#v}
zip="Wattline-$version-arm64.zip"
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
gh release download "$tag" --repo "$repo" --pattern "$zip" --pattern SHA256SUMS --dir "$temp"
digest=$(shasum -a 256 "$temp/$zip" | awk '{print $1}')
grep -Fxq "$digest  $zip" "$temp/SHA256SUMS"
ditto -x -k "$temp/$zip" "$temp/check"
app="$temp/check/Wattline.app"
codesign --verify --strict "$app"
[[ $(plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist") == "$version" ]]
[[ $(plutil -extract CFBundleIdentifier raw "$app/Contents/Info.plist") == local.wattline.meter ]]
[[ $(lipo -archs "$app/Contents/MacOS/Wattline") == arm64 ]]
[[ $(xcrun vtool -show-build "$app/Contents/MacOS/Wattline" | awk '$1=="minos" {print $2}') == 14.0 ]]
cat > Casks/wattline.rb <<RUBY
cask "wattline" do
  version "$version"
  sha256 "$digest"

  url "https://github.com/markuskreitzer/wattline/releases/download/v#{version}/Wattline-#{version}-arm64.zip"
  name "Wattline"
  desc "Menu bar monitor for battery power, health, and charger profiles"
  homepage "https://github.com/markuskreitzer/wattline"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Wattline.app"
end
RUBY
echo "Verified Wattline $version ($digest)"
