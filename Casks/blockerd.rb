cask "blockerd" do
  version "1.0.0"
  sha256 "fb67cfe2cae900d1505c9f732a5d2f6ff78e53a39bf3c3a0ace88f4cf217df10"

  url "https://downloads.blockerd.app/v#{version}/Blocker-macos-universal.dmg"
  name "BlockerD"
  desc "High-performance DNS ad, tracker, and AI threat blocker"
  homepage "https://blockerd.app"

  depends_on macos: ">= :sonoma"

  app "Blocker.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Blocker.app"],
                   sudo: false
  end

  uninstall quit: "com.local.dnsfilter.app"

  zap trash: [
    "~/Library/Preferences/com.local.dnsfilter.*",
    "~/Library/Application Support/Blocker",
  ]

  caveats <<~EOS
    Blocker.app has been installed to /Applications.
    Open Blocker from Applications or Spotlight to start DNS protection.
    If macOS shows a security prompt on first launch (pre-notarization beta),
    allow it under System Settings -> Privacy & Security -> Open Anyway.
  EOS
end
