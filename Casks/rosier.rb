cask "rosier" do
  version "0.6.0"

  on_arm do
    sha256 "8e7ffb3f66ba1472c455dd729495a6c57e4efd27d9438633e8567b161563b557"
    url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-aarch64-apple-darwin.zip"
  end
  on_intel do
    sha256 "50317c2aad4c5a9110ff76d72127f717bd814008564b2a3fe39cb1baaabf6e7d"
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
