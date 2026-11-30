# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/msky-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "065fdc22e6339268588722e7285d3e491e8278fbf7b498a511f4128da6bdad8f"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/msky-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "c7d68c11ec5dfd8ac7ca351ea4a62044016a8344757c13828a6f50b787e8a5b5"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/msky-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4dc5fdcdd6c4d942d66d50c818beab46db369424d1fa40f7b3d00206cd5bd0d3"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/msky-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3a2f5dc20d5ed60683c439a98ca2b15007882f2abc8b6ecab3f3094a54697f7"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
