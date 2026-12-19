# typed: false
# frozen_string_literal: true

class SlackcliAT0211 < Formula
  desc "Slack CLI - Interact with Slack from command line"
  homepage "https://github.com/shaharia-lab/slackcli"
  version "0.21.1"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.1/slackcli-macos"
      sha256 "92dce4620e6a6327b722e70295d7b4cd88d3c4997dbbc729a13008163015d280"

      def install
        bin.install "slackcli-macos" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.1/slackcli-macos-arm64"
      sha256 "829a64a9aabcc2ad032d088fe4d20df00e383af03ba0ebf59c86312d9cc77f23"

      def install
        bin.install "slackcli-macos-arm64" => "slackcli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.1/slackcli-linux"
      sha256 "1fce767ed70021732c7384cba85995850a076d7b09b8597b9cee553107e82b25"

      def install
        bin.install "slackcli-linux" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.1/slackcli-linux-arm64"
      sha256 "b0561a36b1e1a76e0f2b709bc21ca86f9ad82ebb5f033986fa85816fb9973f03"

      def install
        bin.install "slackcli-linux-arm64" => "slackcli"
      end
    end
  end

  test do
    system "\#{bin}/slackcli", "--version"
  end
end
