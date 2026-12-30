cask "ulan" do
  version "1.0.0"
  sha256 "dd3bc99286e48e3b8dad873b0561a31cb125f69e4a73ccfad034427247afcf2b"

  url "https://github.com/priller-dev/ulan/releases/download/v#{version}/Ulan-#{version}-arm64.zip"
  name "Ulan"
  desc "All your VPNs in one place: menu bar switcher, app and command"
  homepage "https://github.com/priller-dev/ulan"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Ulan.app"
  binary "#{appdir}/Ulan.app/Contents/MacOS/ulan"

  uninstall launchctl: "app.ulan.engine",
            delete:    [
              "/Library/LaunchDaemons/app.ulan.engine.plist",
              "/Library/PrivilegedHelperTools/app.ulan.engine",
              "/var/run/ulan.sock",
            ]

  zap delete: [
        "/var/db/ulan",
        "/var/log/ulan.crash.log",
        "/var/log/ulan.log",
      ],
      trash:  [
        "~/Library/Application Support/app.ulan",
        "~/Library/Caches/app.ulan",
        "~/Library/WebKit/app.ulan",
      ]

  caveats <<~EOS
    Ulan isn't notarized by Apple yet. Once after installing, and after each
    upgrade, allow it to open with:

      xattr -dr com.apple.quarantine /Applications/Ulan.app

    Then open Ulan: its setup asks which VPNs you use and installs what they need.

    Upgrading stops Ulan's engine, so connected VPNs disconnect; Ulan asks for
    your password once to start it again.
  EOS
end
