cask "blockerd" do
  version "1.0.0"
  sha256 "2c4df519cb02062aa4c2dd568795beedbbc7fc192ae720e86c60012d3f96d6c5"

  url "https://downloads.blockerd.app/v#{version}/Blocker-macos-universal.dmg"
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
