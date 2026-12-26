cask "blockerd" do
  version "0.1.0-beta.10"
  sha256 "17c3a507ee5fbce8f0f4792cc656fe7688034f679abd2119778063978f81761e"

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

  uninstall quit:      ["app.blockerd", "com.local.dnsfilter"],
            launchctl: ["app.blockerd.service", "com.local.dnsfilter.service"],
            delete:    [
              "/Library/LaunchDaemons/app.blockerd.service.plist",
              "/Library/LaunchDaemons/com.local.dnsfilter.service.plist",
            ]

  zap trash: [
    "~/Library/Preferences/app.blockerd.*",
    "~/Library/Preferences/com.local.dnsfilter.*",
    "~/Library/Application Support/BlockerD",
    "~/Library/Application Support/Blocker",
  ]

  caveats <<~EOS
    BlockerD.app has been installed to /Applications.
    Open BlockerD from Applications or Spotlight to start DNS protection.
    If macOS shows a security prompt on first launch (pre-notarization beta),
    allow it under System Settings -> Privacy & Security -> Open Anyway.
  EOS
end
