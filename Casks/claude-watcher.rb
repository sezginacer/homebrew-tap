cask "claude-watcher" do
  version "1.4.5"
  sha256 "64bc4875c4cc42e4dc31ee2dce27cfc135d9ec0d2d02cc25e6f2b1ca3b984a9f"

  url "https://github.com/sezginacer/claude-watcher/releases/download/v#{version}/ClaudeWatcher-#{version}.zip"
  name "Claude Watcher"
  desc "Menu bar app that shows your Claude usage limits"
  homepage "https://github.com/sezginacer/claude-watcher"

  depends_on macos: :ventura

  app "Claude Watcher.app"

  # App is ad-hoc signed, not notarized: drop quarantine so it opens without the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Claude Watcher.app"],
        must_succeed:   false,
        writable_paths: ["Claude Watcher.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.sezginacer.claude-watcher"

  zap trash: "~/Library/Preferences/com.sezginacer.claude-watcher.plist"
end
