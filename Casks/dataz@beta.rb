cask "dataz@beta" do
  arch arm: "arm64", intel: "x64"

  version "0.6.80-beta.20261216.3"
  sha256 arm:   "98020388a07d651a38ceb1de30429865c4a59950bd36c8142d4a786240b4ca84",
         intel: "e04ccfe33735f69dd2ff7bb28781a016b90f85dae3bec379bdff7be9a7688862"

  url "https://github.com/Mfuon2/dataz/releases/download/v#{version}/dataz_#{version}_#{arch}.dmg"
  name "Dataz"
  desc "Database IDE and SQL editor"
  homepage "https://github.com/Mfuon2/dataz"

  conflicts_with cask: "dataz"

  app "dataz.app"
  command_wrapper "dataz", executable: "/usr/bin/open", args: ["-a", "#{appdir}/dataz.app"]
end
