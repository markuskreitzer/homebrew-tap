cask "wattline" do
  version "1.0.1"
  sha256 "62de04dbef539359343bd14e98889aef2bb8c6146e7597acbd51e8e1c86212ee"

  url "https://github.com/markuskreitzer/wattline/releases/download/v#{version}/Wattline-#{version}-arm64.zip"
  name "Wattline"
  desc "Menu bar monitor for battery power, health, and charger profiles"
  homepage "https://github.com/markuskreitzer/wattline"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Wattline.app"
end
