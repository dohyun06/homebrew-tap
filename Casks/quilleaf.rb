cask "quilleaf" do
  version "0.9.4"
  sha256 "e8e4502970317f29b0de134320b588f60fdf91ae669851c20b32bc9db81615a8"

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
