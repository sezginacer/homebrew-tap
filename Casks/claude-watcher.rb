cask "claude-watcher" do
  version "1.1.0"
  sha256 "767fb7c8a4383ce9d74a102af0441d5ba6e930bce6af06c7fa2451fd15cfb25e"

  url "https://github.com/sezginacer/claude-watcher/releases/download/v#{version}/ClaudeWatcher-#{version}.zip"
  name "Claude Watcher"
  desc "Menu bar app that shows your Claude usage limits"
  homepage "https://github.com/sezginacer/claude-watcher"

  depends_on macos: ">= :ventura"

  app "Claude Watcher.app"

  # App is ad-hoc signed, not notarized: drop quarantine so it opens without the Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Claude Watcher.app"]
  end

  uninstall quit: "com.sezginacer.claude-watcher"

  zap trash: "~/Library/Preferences/com.sezginacer.claude-watcher.plist"
end
