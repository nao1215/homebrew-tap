cask "rosier" do
  version "0.9.2"

  sha256 "220b0489a9f929f783bce22a3ae479b8d9e0f040e21c326f5d62ed4326e1b446"
  url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-aarch64-apple-darwin.zip"

  name "Rosier"
  desc "Fast viewer for huge folders of pictures and videos"
  homepage "https://github.com/nao1215/rosier"

  # Apple silicon only: Homebrew no longer builds Intel libmpv.
  depends_on arch: :arm64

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
