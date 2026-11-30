class Terrace < Formula
  desc "Shared, gated infrastructure runs for you and your AI agent"
  homepage "https://github.com/leeovery/terrace"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/terrace/releases/download/v#{version}/terrace_#{version}_darwin_arm64.tar.gz"
    sha256 "6a4774c85e44a720db817df7bf2e5f1a5277df212af1da41e8e55cc5f9535ffa"
  end
  on_intel do
    url "https://github.com/leeovery/terrace/releases/download/v#{version}/terrace_#{version}_darwin_amd64.tar.gz"
    sha256 "93be658bd3323a85858ed221b8f2f586bdcd8be5c015acb0e8bc2325c9ae366e"
  end

  def install
    bin.install "terrace"
  end

  test do
    assert_match "terrace #{version}", shell_output("#{bin}/terrace --version")
  end
end
