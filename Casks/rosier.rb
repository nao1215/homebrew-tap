cask "rosier" do
  version "0.5.0"

  on_arm do
    sha256 "9053a6923fd3b30371c7cb8045e9d240487f8b91914ebd224856178458240c79"
    url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-aarch64-apple-darwin.zip"
  end
  on_intel do
    sha256 "a07895edd2352c608f5895844ce6ec6159f1cb3fbd1eba905246c484da7fb251"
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
