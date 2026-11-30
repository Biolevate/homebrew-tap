class OnizukaCli < Formula
  desc "CLI tool for Biolevate operations"
  homepage "https://github.com/Biolevate/biolevops-onizuka"
  version "1.0.66"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.66/ozk-darwin-arm64.tar.gz"
      sha256 "3446d3cb6afcca4f503e0a48be3321955feaf4dd4023da9dd3878d1834ef6fb3"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.66/ozk-darwin-amd64.tar.gz"
      sha256 "710b45490565cd00edf19edfc2dfe63bb0fac823f935b7ffebab13a0b947b1ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.66/ozk-linux-arm64.tar.gz"
      sha256 "928640851c0f4ef9729b54ad21a4d7078de36ca39922ef81a43afbe0b3f60132"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.66/ozk-linux-amd64.tar.gz"
      sha256 "ee90c922c21f7d9bc357a60f78a64c4f79aeabad5dc81b0aff565d9e3928b11e"
    end
  end

  def install
    bin.install "ozk"
  end

  test do
    system "#{bin}/ozk", "--version"
  end
end 
