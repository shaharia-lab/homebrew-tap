# typed: false
# frozen_string_literal: true

class FerroxAT0110 < Formula
  desc "High-performance, stateless LLM API gateway"
  homepage "https://github.com/shaharia-lab/ferrox"
  version "0.11.0"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.0/ferrox-x86_64-apple-darwin.tar.gz"
      sha256 "c8763a835d3551937e156352149a81e7f66f1f86a33e8abb41c4ac6169621a30"
      def install
        bin.install "ferrox"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.0/ferrox-aarch64-apple-darwin.tar.gz"
      sha256 "80813979e059e1500bab38a2ba5d86a42a5490dc0b81195b288e8cce0041b85d"
      def install
        bin.install "ferrox"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.0/ferrox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c724890f1465e10702775334dfe92f1554638564194cfd9f608ecdf1a1de62f"
      def install
        bin.install "ferrox"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.0/ferrox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87b9a94b87a2d9d57e7b59c94e7625b7b04b593a52805ad955311529b19f2262"
      def install
        bin.install "ferrox"
      end
    end
  end

  test do
    system "#{bin}/ferrox", "--version"
  end
end
