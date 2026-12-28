cask "blockerd" do
  version "0.1.0-beta.10"
  sha256 "1c84aab9f046d360ae271926e93b854d5a120d073988a686703bb72710687062"

  url "https://downloads.blockerd.app/v#{version}/BlockerD-macos-universal.dmg"
  name "BlockerD"
  desc "High-performance DNS ad, tracker, and AI threat blocker"
  homepage "https://blockerd.app"

  depends_on macos: ">= :sonoma"

  app "BlockerD.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/BlockerD.app"],
        must_succeed: false
  end

  uninstall quit:      "app.blockerd",
            launchctl: "app.blockerd.service",
            delete:    "/Library/LaunchDaemons/app.blockerd.service.plist"

  zap trash: [
    "~/Library/Preferences/app.blockerd.*",
    "~/Library/Application Support/BlockerD",
  ]

  caveats <<~EOS
    BlockerD.app has been installed to /Applications.
    Open BlockerD from Applications or Spotlight to start DNS protection.
    If macOS shows a security prompt on first launch (pre-notarization beta),
    allow it under System Settings -> Privacy & Security -> Open Anyway.
  EOS
end
