# typed: false
# frozen_string_literal: true

class SlackcliAT0200 < Formula
  desc "Slack CLI - Interact with Slack from command line"
  homepage "https://github.com/shaharia-lab/slackcli"
  version "0.20.0"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.20.0/slackcli-macos"
      sha256 "287d81694bbec30d3b5afb5e3d8f79dab47992d7b13e8ab54ffc076aec74f171"

      def install
        bin.install "slackcli-macos" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.20.0/slackcli-macos-arm64"
      sha256 "808cf9c2f4ce43a1aa400e21bb4fb343e9425bda53327eb637575c59bcda23b9"

      def install
        bin.install "slackcli-macos-arm64" => "slackcli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.20.0/slackcli-linux"
      sha256 "b7fe5b07ffff2eb13677c615fbd1663b0afba7f45a4406c88780e6e568b518ef"

      def install
        bin.install "slackcli-linux" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.20.0/slackcli-linux-arm64"
      sha256 "2c18322f9734b82f684c009b88588179f2e4935828d5bc9463bb15ec56a9d95b"

      def install
        bin.install "slackcli-linux-arm64" => "slackcli"
      end
    end
  end

  test do
    system "\#{bin}/slackcli", "--version"
  end
end
