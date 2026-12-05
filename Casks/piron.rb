cask "piron" do
  version "0.4.12"
  sha256 "b884522b99c21b832ba8df281d184441c5ae7cf384c2f7b7cc30fb5dfa73ecc4"

  url "https://github.com/iyazerski/piron/releases/download/v#{version}/Piron.zip"
  name "Piron"
  desc "Tiny and fast native app for coding agents, powered by pi"
  homepage "https://iyazerski.github.io/piron/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Piron.app"

  uninstall launchctl: [
              "dev.iyazerski.piron",
              "dev.iyazerski.piron.engine",
            ],
            quit:      "dev.iyazerski.piron"

  zap trash: [
    "~/Library/Application Support/Piron",
    "~/Library/LaunchAgents/dev.iyazerski.piron.plist",
    "~/Library/Logs/Piron",
  ]

  caveats <<~EOS
    Piron guides you through installing pi and signing in to a model provider on first launch.

    Piron isn't notarized by Apple, so macOS blocks it the first time you open it.
    To allow it, open Piron once, then go to System Settings > Privacy & Security
    and click "Open Anyway" next to the message about Piron.
  EOS
end
