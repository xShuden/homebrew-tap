class Libsentra < Formula
  desc "Explainable supply-chain security CLI for open-source package ecosystems"
  homepage "https://libsentra.com"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.1.4/libsentra_darwin_arm64.tar.gz"
      sha256 "f312a9a88fa40f2a214659b4632f578ef8aa60d0908f9c30528f4fc79307e3ba"
    end
    on_intel do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.1.4/libsentra_darwin_amd64.tar.gz"
      sha256 "927830d24f02356d1f64346ecfd78fb298bf980cd33e84c61d1f40559cd778c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.1.4/libsentra_linux_arm64.tar.gz"
      sha256 "b5684dc89468c36266b5087136863559d1c77d915d4cc8795338c17b35fa267a"
    end
    on_intel do
      url "https://github.com/xShuden/libsentra-cli/releases/download/v0.1.4/libsentra_linux_amd64.tar.gz"
      sha256 "1f9a6bfb68529f98fd6bb6a6e9585a354479fa1175194d12691266d4b3ff17de"
    end
  end

  def install
    bin.install "libsentra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/libsentra version")
  end
end
