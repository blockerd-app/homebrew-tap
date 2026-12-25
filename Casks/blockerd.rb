cask "blockerd" do
  version "0.1.0-beta.10"
  sha256 "37311eda38dad636886b66b894da63867535952947cf7b1fc0bcc0c2255d5eec"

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
