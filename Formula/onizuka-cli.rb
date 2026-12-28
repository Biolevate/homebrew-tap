class OnizukaCli < Formula
  desc "CLI tool for Biolevate operations"
  homepage "https://github.com/Biolevate/biolevops-onizuka"
  version "1.0.70"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.70/ozk-darwin-arm64.tar.gz"
      sha256 "646e7753b458b4ae1af4449b09e6c3e0035f4440f355efd240d7b9816057fda6"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.70/ozk-darwin-amd64.tar.gz"
      sha256 "f1d5eb97987c65e0a2e817ddfcda30646ebf066550aa0d7fa262a16cdb67f72c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.70/ozk-linux-arm64.tar.gz"
      sha256 "ef07dc674f1a5f8f4840816517e62df68821a40c41174f8884259cb3daf10947"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.70/ozk-linux-amd64.tar.gz"
      sha256 "24c7a1155b437b904117b2075f26da711a89611e2d845f1fd7610393e8ec127f"
    end
  end

  def install
    bin.install "ozk"
  end

  test do
    system "#{bin}/ozk", "--version"
  end
end 
