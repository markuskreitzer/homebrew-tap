cask "wattline" do
  version "1.0.0"
  sha256 "ce69875ea97858f9a9538b2f14b7fef240cd2be3bc61976b825298062e1dca55"

  url "https://github.com/markuskreitzer/wattline/releases/download/v#{version}/Wattline-#{version}-arm64.zip"
  name "Wattline"
  desc "Menu bar monitor for battery power, health, and charger profiles"
  homepage "https://github.com/markuskreitzer/wattline"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Wattline.app"
end
