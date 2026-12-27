class OnizukaCli < Formula
  desc "CLI tool for Biolevate operations"
  homepage "https://github.com/Biolevate/biolevops-onizuka"
  version "1.0.68"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.68/ozk-darwin-arm64.tar.gz"
      sha256 "b092d3d679c487b6f64dba3a7a628a4ee5b77f923af341d7509ad08b4fb955f6"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.68/ozk-darwin-amd64.tar.gz"
      sha256 "ce9245d7a6df88d161510d8f8cd87609123afe074dbba2682e29c035eaa331fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.68/ozk-linux-arm64.tar.gz"
      sha256 "c08e9471e28a1f8029a68bb0ba4ed0c1ae7dddd26ee97c0ae7d22e20f872e917"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.68/ozk-linux-amd64.tar.gz"
      sha256 "1904608f34f96729c4eab890e80c418558bad505b4574e7d5895eb348b84b93d"
    end
  end

  def install
    bin.install "ozk"
  end

  test do
    system "#{bin}/ozk", "--version"
  end
end 
