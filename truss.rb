# typed: false
# frozen_string_literal: true

class Truss < Formula
  desc "Rust image toolkit for CLI, HTTP, and WASM workflows"
  homepage "https://github.com/nao1215/truss"
  version "0.28.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/truss/releases/download/v0.28.3/truss-v0.28.3-x86_64-apple-darwin.tar.gz"
      sha256 "9c8e9088ae25a6c30f0db27dea3b49f932b4672c29f7382d96fbe22d8b57db30"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/truss/releases/download/v0.28.3/truss-v0.28.3-aarch64-apple-darwin.tar.gz"
      sha256 "d5f70aca9a7add908b8f07c7e0b30a397a80ef17662b822d6f6efd6ff4e214fa"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/truss/releases/download/v0.28.3/truss-v0.28.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4b6dad66514e96edeaa9ede97f687bb7e549bbbd23f0f1fabe4834d0212e84b"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/truss/releases/download/v0.28.3/truss-v0.28.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "717d9c13c004531a6ed93cb28475ec83cf65fc4efcb9e352afdcff8bdb320e84"
    end
  end

  def install
    bin.install "truss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/truss --version")
  end
end
