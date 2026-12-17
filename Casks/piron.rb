cask "piron" do
  version "0.6.2"
  sha256 "c318cb46ea2c811adf41e79e66e7d5c5c1c82073daf948fde36e805ea1fd3f88"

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
  EOS
end
