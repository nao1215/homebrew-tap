cask "rosier" do
  version "0.5.2"

  on_arm do
    sha256 "dbfd698625ad90e06b2fa6a1ce610ee5b35c3e38cb00aba9cb0e2491e9905cdf"
    url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-aarch64-apple-darwin.zip"
  end
  on_intel do
    sha256 "a6de9d60c361b7033a7b62ff270d258af772c64b906ce5c70699ef83ad3c32b1"
    url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-x86_64-apple-darwin.zip"
  end

  name "Rosier"
  desc "Fast viewer for huge folders of pictures and videos"
  homepage "https://github.com/nao1215/rosier"

  livecheck do
    skip "Updated by the release workflow."
  end

  app "Rosier.app"

  # Not notarized: without this, macOS refuses to open it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Rosier.app"]
  end

  zap trash: [
    "~/.local/share/rosier",
    "~/.cache/rosier",
  ]
end
