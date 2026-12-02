# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/msky-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "cb6a6e7eb27fdb61a3d85aab79a14358d9bae2181bf51eebe85b738d361a9e24"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/msky-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c49fff93ecdf671700ceab0d121ebe16e31eca458d480d21d8b1d1368fa8f2a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/msky-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4b50050584b9a74064971ef80959d4c76be547061e0ff0947b9b9a2d7367291"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/msky-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4404ba78fd3c73d9feab65b036357bf214296e946878cfe6d8cbbcd1bfeb900"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
