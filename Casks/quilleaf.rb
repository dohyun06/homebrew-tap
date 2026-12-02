cask "quilleaf" do
  version "0.2.1"
  sha256 "a30e92d8600cc950981c06636bd6eca039bbb5479a20ec5f96a9d73af01e7100"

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
