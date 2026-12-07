cask "clipsync" do
  version "0.2.8"
  sha256 "a3a80e797f75c9fd3820aa2e455ffc090df08c3d4e3bcc99a334d484f3bb1e96"

  url "https://github.com/iyazerski/clipsync/releases/download/v#{version}/clipsync-#{version}-darwin-universal.tar.gz"
  name "clipsync"
  desc "Sync your clipboard across devices over any network"
  homepage "https://github.com/iyazerski/clipsync"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "clipsync.app"

  uninstall launchctl: "dev.iyazerski.clipsync",
            quit:      "dev.iyazerski.clipsync"

  zap trash: [
    "~/Library/Application Support/clipsync",
    "~/Library/LaunchAgents/dev.iyazerski.clipsync.plist",
    "~/Library/Logs/clipsync",
    "~/Library/Logs/clipsync.log",
  ]
end
