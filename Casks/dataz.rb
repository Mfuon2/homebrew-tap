cask "dataz" do
  arch arm: "arm64", intel: "x64"

  version "0.6.80"
  sha256 arm:   "601a2c4ea20c36c512523767ccad2148a108fee37b80062ebd3decf0104952ed",
         intel: "1a5a16fa160c9be3c9ab43b5800c60792887c71d6d1f8b0c94377819dfdb0cc3"

  url "https://github.com/Mfuon2/dataz/releases/download/v#{version}/dataz_#{version}_#{arch}.dmg"
  name "Dataz"
  desc "Database IDE and SQL editor"
  homepage "https://github.com/Mfuon2/dataz"

  conflicts_with cask: "dataz@beta"

  app "dataz.app"
  command_wrapper "dataz", executable: "/usr/bin/open", args: ["-a", "#{appdir}/dataz.app"]
end
