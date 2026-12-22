cask "quilleaf" do
  version "0.12.5"
  sha256 "9211dfada17831f65cbfde79ce5d806df8468d50c997a508abc8a1230b7a4418"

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
