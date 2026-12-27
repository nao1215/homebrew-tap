cask "rosier" do
  version "0.23.0"

  sha256 "b021d06064869e8bac74bcb7fa9eec0d18738f5e4cc09c5134e1f4a2cf1bd3eb"
  url "https://github.com/nao1215/rosier/releases/download/v#{version}/rosier-v#{version}-aarch64-apple-darwin.zip"

  name "Rosier"
  desc "Fast viewer for huge folders of pictures, videos and comics"
  homepage "https://rosierviewer.com/"

  # Apple silicon only: Homebrew no longer builds Intel libmpv.
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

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
