cask "blockerd" do
  version "0.1.0-beta.14"
  sha256 "4363a0326f3d7a34e9cd27a96b09dccd41db192bfc4c79677d29d0772273ad64"

  url "https://downloads.blockerd.app/v#{version}/BlockerD-macos-universal.dmg?r=2"
  name "BlockerD"
  desc "High-performance DNS ad, tracker, and AI threat blocker"
  homepage "https://blockerd.app"

  auto_updates true
  depends_on macos: :sonoma

  app "BlockerD.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/BlockerD.app"],
        must_succeed: false
  end

  uninstall quit: "app.blockerd"

  zap script: {
        executable: "/bin/sh",
        args:       [
          "-c",
          "/bin/launchctl bootout system/app.blockerd.service 2>/dev/null || true; " \
          "/bin/rm -f /Library/LaunchDaemons/app.blockerd.service.plist",
        ],
        sudo:       true,
      },
      trash:  [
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
