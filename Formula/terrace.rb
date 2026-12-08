class Terrace < Formula
  desc "Shared, gated infrastructure runs for you and your AI agent"
  homepage "https://github.com/leeovery/terrace"
  version "0.2.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/terrace/releases/download/v#{version}/terrace_#{version}_darwin_arm64.tar.gz"
    sha256 "836dfbab3734c22c10864aaa63ad70fa38628ec9304afd309da45606450d743e"
  end
  on_intel do
    url "https://github.com/leeovery/terrace/releases/download/v#{version}/terrace_#{version}_darwin_amd64.tar.gz"
    sha256 "228d0b784e23cd7fcfa19a066ace68664ad052044b983419a490e6110d2f11c6"
  end

  def install
    bin.install "terrace"
  end

  test do
    assert_match "terrace #{version}", shell_output("#{bin}/terrace --version")
  end
end
