cask "piron" do
  version "0.4.14"
  sha256 "f83a1b71798b127e7e1e04fc283c471adb048b3323d210e9468d0b778b0b9d65"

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
