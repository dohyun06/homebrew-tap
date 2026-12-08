cask "quilleaf" do
  version "0.6.6"
  sha256 "fc23bc8a604b093d13b3ada72f4f7c6843e288b0826c24b54c2e52e519e5346f"

  url "https://github.com/dohyun06/quilleaf-releases/releases/download/v#{version}/quilleaf_#{version}_aarch64.dmg"
  name "quilleaf"
  desc "Markdown notes app"
  homepage "https://github.com/dohyun06/quilleaf-releases"

  # shortcut: no Intel dmg while releases are built by hand on an Apple Silicon Mac; restore `arch` once CI builds both
  depends_on arch: :arm64

  app "quilleaf.app"

  # shortcut: the app is not notarized, so Gatekeeper would block it; drop once it is signed
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/quilleaf.app"]
  end

  zap trash: "~/Library/Application Support/dev.dohyun06.quilleaf"
end
