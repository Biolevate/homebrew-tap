class OnizukaCli < Formula
  desc "CLI tool for Biolevate operations"
  homepage "https://github.com/Biolevate/biolevops-onizuka"
  version "1.0.69"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.69/ozk-darwin-arm64.tar.gz"
      sha256 "8ae7ddd1290210a1ae1e371c8834830a7bad9285bc89f79a0ab605b75d99fd23"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.69/ozk-darwin-amd64.tar.gz"
      sha256 "3f33d648de0821713498166f05af6bf52d3bbe0aedac4e9bcd267f130b5b8c14"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.69/ozk-linux-arm64.tar.gz"
      sha256 "ac743fcd61b9ef32a820434a0d6c452f1927364962338bd6f233c3f7a71de538"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.69/ozk-linux-amd64.tar.gz"
      sha256 "ef4866f2862ab35e54c69d65437f7ea3f05e7f1ef3c33f951d84abb072b3f36c"
    end
  end

  def install
    bin.install "ozk"
  end

  test do
    system "#{bin}/ozk", "--version"
  end
end 
