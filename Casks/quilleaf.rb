cask "quilleaf" do
  version "0.2.4"
  sha256 "f5c2f9d70cb46c01288df1751789b48f56dc4f299163901eabfdb790ddebb699"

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
