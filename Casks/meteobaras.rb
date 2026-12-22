cask "meteobaras" do
  version "0.6.1"
  sha256 "a4be8c8c447d66d0eee62f845c83f60fd21fb119381304b97e206302c7b5a240"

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
