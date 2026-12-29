cask "quilleaf" do
  version "0.12.8"
  sha256 "dd675dfe5fe4c0f22304fc30700eec0b8d055de0ef31d728149e0473fd94fa18"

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
