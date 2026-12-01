class Press < Formula
  desc "Builds, signs, notarises and ships a project's release on a Mac"
  homepage "https://github.com/leeovery/press"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/press/releases/download/v#{version}/press_#{version}_darwin_arm64.tar.gz"
    sha256 "52ca0cffdc9d54d0387c6db8328f696f40387859b7c8a94f715c8a04433ba041"
  end
  on_intel do
    url "https://github.com/leeovery/press/releases/download/v#{version}/press_#{version}_darwin_amd64.tar.gz"
    sha256 "fecffca1aeb34ca010deaa17d301a40e30bd2787bc4e4619c56ea4b5b114b6e8"
  end

  def install
    bin.install "press"
  end

  test do
    assert_match "press version #{version}", shell_output("#{bin}/press --version")
  end
end
