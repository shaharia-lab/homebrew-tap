# typed: false
# frozen_string_literal: true

class SlackcliAT0210 < Formula
  desc "Slack CLI - Interact with Slack from command line"
  homepage "https://github.com/shaharia-lab/slackcli"
  version "0.21.0"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.0/slackcli-macos"
      sha256 "57f06ade87966c72fb0ab67b25e714f6e14d7451de8c79e12ca27bc58b83cee5"

      def install
        bin.install "slackcli-macos" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.0/slackcli-macos-arm64"
      sha256 "040fd77e7dc2a087512f4af3365e34a5a62fe4cbe9336e13ff1f99ef339f7c8a"

      def install
        bin.install "slackcli-macos-arm64" => "slackcli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.0/slackcli-linux"
      sha256 "08ca9321b73f3640a52eb95836fb5746f76d9d687603a76a11e483c80e091d5f"

      def install
        bin.install "slackcli-linux" => "slackcli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/slackcli/releases/download/v0.21.0/slackcli-linux-arm64"
      sha256 "66746fcefb201c20f3cc286a8c5bb7f1848ed728a5c0581e81bad51c4355cade"

      def install
        bin.install "slackcli-linux-arm64" => "slackcli"
      end
    end
  end

  test do
    system "\#{bin}/slackcli", "--version"
  end
end
