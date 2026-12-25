# typed: false
# frozen_string_literal: true

class FerroxAT0120 < Formula
  desc "High-performance, stateless LLM API gateway"
  homepage "https://github.com/shaharia-lab/ferrox"
  version "0.12.0"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.12.0/ferrox-x86_64-apple-darwin.tar.gz"
      sha256 "e868cae29cbc5ce3d21dbaf66787688f5d8f35b62f5facc79fea6ab0e24e9549"
      def install
        bin.install "ferrox"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.12.0/ferrox-aarch64-apple-darwin.tar.gz"
      sha256 "9ac17fd025f99a447ab3951fc013979387eb475a256cc2e4342e1ae4b768cd54"
      def install
        bin.install "ferrox"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.12.0/ferrox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96aede52e158c580622ebe269e6f4d4fbb5a969440077a197cf334153b87581b"
      def install
        bin.install "ferrox"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/shaharia-lab/ferrox/releases/download/v0.12.0/ferrox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "adf25cba5b82d0a48c6a7e9a4930c22099d9f44f28c5cd08b7a3e7efb7b64d4b"
      def install
        bin.install "ferrox"
      end
    end
  end

  test do
    system "#{bin}/ferrox", "--version"
  end
end
