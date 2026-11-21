# typed: false
# frozen_string_literal: true

class SlackcliAT0193 < Formula
  desc "Slack CLI - Interact with Slack from command line"
  homepage "https://github.com/shaharia-lab/slackcli"
  version "0.19.3"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.19.3/slackcli-macos"
      sha256 "6b83f1bb0011159bccdcaa5b3cfb0157f5df48b41b677d37ccdbc9bd4ff64bf0"

      def install
        bin.install "slackcli-macos" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.19.3/slackcli-macos-arm64"
      sha256 "1fdfeb2ef5bfe046d69a045a5aae3875d0d305c5aca82f66ddf94be38bf9cb41"

      def install
        bin.install "slackcli-macos-arm64" => "slackcli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.19.3/slackcli-linux"
      sha256 "2d16ad5c1a05773cfbefb3002f596c3794ca11c3e9f5ef05bf65c297e5fc2b18"

      def install
        bin.install "slackcli-linux" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.19.3/slackcli-linux-arm64"
      sha256 "1d81c83d137a2f712ab976a643c07f7dcbe4d7327c2f13add1fb7053f0e5e999"

      def install
        bin.install "slackcli-linux-arm64" => "slackcli"
      end
    end
  end

  test do
    system "\#{bin}/slackcli", "--version"
  end
end
