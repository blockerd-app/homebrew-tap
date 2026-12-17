cask "blockerd" do
  version "1.0.0"
  sha256 "b60babef9eaa94d6dc789058fa949331c140a5ba06d2d92ff2544d5c2c66c0cd"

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

  uninstall quit: "com.local.dnsfilter"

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
