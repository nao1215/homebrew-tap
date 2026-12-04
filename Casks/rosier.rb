cask "rosier" do
  version "0.5.1"

  on_arm do
    sha256 "00bd4c1599a7bc9e04b0baf4d5218cdc77e4ff2a232195833f45ab62a76b1c6f"
    url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-aarch64-apple-darwin.zip"
  end
  on_intel do
    sha256 "ade0a4ce994fc05a32a50059a1b30c8d836411914324e2142a47f1cbc5873507"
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
