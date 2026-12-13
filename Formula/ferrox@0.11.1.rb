# typed: false
# frozen_string_literal: true

class FerroxAT0111 < Formula
  desc "High-performance, stateless LLM API gateway"
  homepage "https://github.com/shaharia-lab/ferrox"
  version "0.11.1"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.1/ferrox-x86_64-apple-darwin.tar.gz"
      sha256 "3b131990d161796c0e6bb6c88b5fc03c88871292a4407bc7ea7f5234a90ac34f"
      def install
        bin.install "ferrox"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.1/ferrox-aarch64-apple-darwin.tar.gz"
      sha256 "47eee8f14ecb1c6bdf3940937d7a16a54fa08e1cdc9aa978796d3317f287b23e"
      def install
        bin.install "ferrox"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.1/ferrox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15cee7f93ed265e6d46b56e74730f47b729777e49d22d2c4df15bd7dac345018"
      def install
        bin.install "ferrox"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.11.1/ferrox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23dec39a7f805025cbf4d382f357e7af0f0de223acb905a88717bc9237040f2c"
      def install
        bin.install "ferrox"
      end
    end
  end

  test do
    system "#{bin}/ferrox", "--version"
  end
end
