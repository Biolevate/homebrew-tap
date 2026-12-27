class OnizukaCli < Formula
  desc "CLI tool for Biolevate operations"
  homepage "https://github.com/Biolevate/biolevops-onizuka"
  version "1.0.67"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.67/ozk-darwin-arm64.tar.gz"
      sha256 "209b310fdc7e04ed0c07e2ca0b9aca120f0654756b7b140feb56481b7687c3e2"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.67/ozk-darwin-amd64.tar.gz"
      sha256 "4781a44c4f8f73706ee5ef503dd493e4da2bb5157be99361a101285f38eab272"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.67/ozk-linux-arm64.tar.gz"
      sha256 "1006feca0a169713c22bcde37e0a752bf972242ac37c4abb5aeb39b6f09e2237"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.67/ozk-linux-amd64.tar.gz"
      sha256 "ab2cc9ef489d3faac41b968f7255b9e616de722e2d837db612fa10c176f6d332"
    end
  end

  def install
    bin.install "ozk"
  end

  test do
    system "#{bin}/ozk", "--version"
  end
end 
