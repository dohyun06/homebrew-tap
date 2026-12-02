cask "quilleaf" do
  version "0.1.0"
  sha256 "51ca565210215d00b022360a1e3fa3e65f79d68128a22b530c033ba702ca392d"

  url "https://github.com/dohyun06/quilleaf-releases/releases/download/v#{version}/quilleaf_#{version}_universal.dmg"
  name "quilleaf"
  desc "Markdown notes app"
  homepage "https://github.com/dohyun06/quilleaf-releases"

  app "quilleaf.app"

  # shortcut: the app is not notarized, so Gatekeeper would block it; drop once it is signed
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/quilleaf.app"]
  end

  zap trash: "~/Library/Application Support/dev.dohyun06.quilleaf"
end
