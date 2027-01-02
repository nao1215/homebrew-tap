cask "rosier" do
  version "0.28.0"

  sha256 "47b668dcf25faeb71e15e27664c526da9e8469a1f1f994b1693697bd4dd2325b"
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
