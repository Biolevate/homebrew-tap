class OnizukaCli < Formula
  desc "CLI tool for Biolevate operations"
  homepage "https://github.com/Biolevate/biolevops-onizuka"
  version "1.0.65"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.65/ozk-darwin-arm64.tar.gz"
      sha256 "9d4a37fcff162b49ef0cfa2ad06f9949ea11e0c6ea8f07052035850fee3a3397"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.65/ozk-darwin-amd64.tar.gz"
      sha256 "bbc9802c11ae05e4d0e0014cdd6500775bb9a18b0e21511ee392761be6f669e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.65/ozk-linux-arm64.tar.gz"
      sha256 "51e3df8368462d6c86af1b894c2ab9c36ea97d664dfa613eeb3d8ebb5d18ff5e"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.65/ozk-linux-amd64.tar.gz"
      sha256 "c69336858b7f52d5e53b40be82c51fd8ec1ab7c0854331c0dd2c1d7d1ec06a24"
    end
  end

  def install
    bin.install "ozk"
  end

  test do
    system "#{bin}/ozk", "--version"
  end
end 
