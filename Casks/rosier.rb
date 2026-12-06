cask "rosier" do
  version "0.7.0"

  on_arm do
    sha256 "c224e703a79c45b464600ae0c4007df675dddd3d771b6b4cf48fc38ea0f09986"
    url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-aarch64-apple-darwin.zip"
  end
  on_intel do
    sha256 "a177b7a392833be8b424f96c53cdfff79ddaea69f82ccd6fcbe8794c86a1e4f2"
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
