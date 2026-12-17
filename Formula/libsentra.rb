class Libsentra < Formula
  desc "Explainable supply-chain security CLI for open-source package ecosystems"
  homepage "https://libsentra.com"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.2.1/libsentra_darwin_arm64.tar.gz"
      sha256 "df64be3689576c49fcbbd820ba3b855ffd54afbd382f46c71a4dd8c78fe5d65a"
    end
    on_intel do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.2.1/libsentra_darwin_amd64.tar.gz"
      sha256 "3e636c854ee506a2726fb927ece8454636cfc88223068b6efe7ee4cec1905270"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.2.1/libsentra_linux_arm64.tar.gz"
      sha256 "411be1b2e29651e40e43d89b1a87a2115d35fc27f1516cd580d9b4bab6ead574"
    end
    on_intel do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.2.1/libsentra_linux_amd64.tar.gz"
      sha256 "7de0a9dd3ad9a037a7daddaec3a032a7dc05162b9269e147e0c515de12981590"
    end
  end

  def install
    bin.install "libsentra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/libsentra version")
  end
end
