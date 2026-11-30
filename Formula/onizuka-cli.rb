class OnizukaCli < Formula
  desc "CLI tool for Biolevate operations"
  homepage "https://github.com/Biolevate/biolevops-onizuka"
  version "1.0.64"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.64/ozk-darwin-arm64.tar.gz"
      sha256 "f62658ab531376156185f0744ef86dffd436b55eb8d41209902bc4ee18219ceb"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.64/ozk-darwin-amd64.tar.gz"
      sha256 "20000e61edd98a1d9abbce683428445d1a81613caa12558b403d0c94db3a651f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.64/ozk-linux-arm64.tar.gz"
      sha256 "509f2a7cb4f390dd149873d76231bb0cfcd460da7a32392536cc85fe814a6c0a"
    else
      url "https://github.com/Biolevate/homebrew-tap/releases/download/cli-v1.0.64/ozk-linux-amd64.tar.gz"
      sha256 "ca67ce5d12ce892e88763341c8c9a49d60c63a0c9ce01d5f23d8463a1deb3be2"
    end
  end

  def install
    bin.install "ozk"
  end

  test do
    system "#{bin}/ozk", "--version"
  end
end 
