cask "blockerd" do
  version "0.1.0-beta.10"
  sha256 "ddf755b2df63f7f0dd49e8f6134e87e2cac7c4a6b35d2fd2b4a97be0696146b5"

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
