class Terrace < Formula
  desc "Shared, gated infrastructure runs for you and your AI agent"
  homepage "https://github.com/leeovery/terrace"
  version "0.4.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/terrace/releases/download/v#{version}/terrace_#{version}_darwin_arm64.tar.gz"
    sha256 "5ad4362d6c5fb513f72aa5bdde4c8224e5f3c667d8d2213d0e69e7046589103d"
  end
  on_intel do
    url "https://github.com/leeovery/terrace/releases/download/v#{version}/terrace_#{version}_darwin_amd64.tar.gz"
    sha256 "38e5661753928b5c9a2093685f8b9b4cc088edad55a1845bc3f12779146eb8ad"
  end

  def install
    bin.install "terrace"
  end

  test do
    assert_match "terrace #{version}", shell_output("#{bin}/terrace --version")
  end
end
