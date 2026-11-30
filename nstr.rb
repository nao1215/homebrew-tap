# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/nstr-v0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "823015dea0115d1db1246d8fb7644e8b4d6af8c51356a3c32ab867f57a229f30"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/nstr-v0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "39bb5838f022bbe259421f48b6f4016bbd50a8f0f60655b1560390d5d3d879fb"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/nstr-v0.17.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a94ca41b6d6a7e096bda3e7223f0b4e81a089414fe9b9b86ea1ab1f82707231b"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/nstr-v0.17.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94f6ed46e6fcff0e86fc68214d0ae53ca6617071b547c0adab5fe9776f3328df"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
