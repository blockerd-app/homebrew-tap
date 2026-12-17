cask "blockerd" do
  version "1.0.2"
  sha256 "316ae6dcf6dceaf72fb97e588bd26a1854c057d1f71128694e7bc73766c0b14b"

  url "https://downloads.blockerd.app/v#{version}/BlockerD-macos-universal.dmg"
  name "BlockerD"
  desc "High-performance DNS ad, tracker, and AI threat blocker"
  homepage "https://blockerd.app"

  depends_on macos: ">= :sonoma"

  app "BlockerD.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/BlockerD.app"],
                   sudo: false
  end

  uninstall quit:      "com.local.dnsfilter",
            launchctl: "com.local.dnsfilter.service",
            delete:    "/Library/LaunchDaemons/com.local.dnsfilter.service.plist"

  zap trash: [
    "~/Library/Preferences/com.local.dnsfilter.*",
    "~/Library/Application Support/Blocker",
  ]

  caveats <<~EOS
    BlockerD.app has been installed to /Applications.
    Open BlockerD from Applications or Spotlight to start DNS protection.
    If macOS shows a security prompt on first launch (pre-notarization beta),
    allow it under System Settings -> Privacy & Security -> Open Anyway.
  EOS
end
