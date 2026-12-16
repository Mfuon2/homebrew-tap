cask "dataz@beta" do
  arch arm: "arm64", intel: "x64"

  version "0.6.79-beta.20261215.2"
  sha256 arm:   "506ac15716eceb5444c4b2f127386484cace6c2a77734319e2918cd56f23ca62",
         intel: "28d6ca0483c8a163e4e9a31f038b92d476f5ceedc1c43f9d442e1071401701f2"

  url "https://github.com/Mfuon2/dataz/releases/download/v#{version}/dataz_#{version}_#{arch}.dmg"
  name "Dataz"
  desc "Database IDE and SQL editor"
  homepage "https://github.com/Mfuon2/dataz"

  conflicts_with cask: "dataz"

  app "dataz.app"
  command_wrapper "dataz", executable: "/usr/bin/open", args: ["-a", "#{appdir}/dataz.app"]
end
