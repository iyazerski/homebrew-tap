cask "clipsync" do
  version "0.3.2"
  sha256 "eb2a27b0da0ab63431952b4634d740dba8a52bbf08d0c7df1617cc07ce7acda5"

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
