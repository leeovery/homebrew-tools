class Press < Formula
  desc "Builds, signs, notarises and ships a project's release on a Mac"
  homepage "https://github.com/leeovery/press"
  version "0.2.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/press/releases/download/v#{version}/press_#{version}_darwin_arm64.tar.gz"
    sha256 "28a76e338ffba4eaaa799024932ebdb1f64dff08ddbad51f38accfa2852bb1d2"
  end
  on_intel do
    url "https://github.com/leeovery/press/releases/download/v#{version}/press_#{version}_darwin_amd64.tar.gz"
    sha256 "09652e39b8aeaf5cade995e471f1dffe49cf4d263d06cab749223a7371e3cd00"
  end

  def install
    bin.install "press"
  end

  test do
    assert_match "press version #{version}", shell_output("#{bin}/press --version")
  end
end
