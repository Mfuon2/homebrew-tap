cask "dataz" do
  arch arm: "arm64", intel: "x64"

  version "0.6.79"
  sha256 arm:   "33ace69ada4afcaddce2953cac2a8550a4a939a6288c354c8179cc3fe68f70ce",
         intel: "98fe4a98a2b6662fde80f32dab6d37825d44f3cc798ae3950572b0e90a25e4f9"

  url "https://github.com/Mfuon2/dataz/releases/download/v#{version}/dataz_#{version}_#{arch}.dmg"
  name "Dataz"
  desc "Database IDE and SQL editor"
  homepage "https://github.com/Mfuon2/dataz"

  conflicts_with cask: "dataz@beta"

  app "dataz.app"
  command_wrapper "dataz", executable: "/usr/bin/open", args: ["-a", "#{appdir}/dataz.app"]
end
