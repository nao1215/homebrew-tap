cask "rosier" do
  version "0.20.0"

  sha256 "b533906a6350ad4ab5cd9ed16ad26b86d88b69c0ef3b89086d49fa696cba55f5"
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
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Rosier.app"]
  end

  zap trash: [
    "~/.local/share/rosier",
    "~/.cache/rosier",
  ]
end
