cask "meteobaras" do
  version "0.6"
  sha256 "3fbf29913fa37c2dd9722360ef5190735333f3c68004e002dac09ce559780989"

  url "https://github.com/fosron/MeteoBaras/releases/download/v#{version}/MeteoBaras-v#{version}.zip"
  name "MeteoBaras"
  desc "Menu bar weather app using data from meteo.lt"
  homepage "https://github.com/fosron/MeteoBaras"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MeteoBaras.app"

  uninstall quit: "com.meteobaras.app"

  zap trash: "~/Library/Preferences/com.meteobaras.app.plist"

  caveats <<~EOS
    MeteoBaras is not notarized by Apple, so macOS blocks its first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine #{appdir}/MeteoBaras.app
  EOS
end
