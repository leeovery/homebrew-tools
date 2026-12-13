class Tick < Formula
  desc "Priority-based task scheduling CLI"
  homepage "https://github.com/leeovery/tick"
  version "0.5.1"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_arm64.tar.gz"
    sha256 "bee191b43282912934a3a804adeaa42c1bfb630f588e401a80fdf676f4d265d3"
  end
  on_intel do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_amd64.tar.gz"
    sha256 "5ebe5d12b14b645326695a579f82eca241e34e9433b3470589af0b6f600f5e70"
  end

  def install
    bin.install "tick"
  end

  test do
    assert_match "tick", shell_output("#{bin}/tick")
  end
end
