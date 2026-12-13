class Tick < Formula
  desc "Priority-based task scheduling CLI"
  homepage "https://github.com/leeovery/tick"
  version "0.4.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_arm64.tar.gz"
    sha256 "803fa6dc7106be1cc34627d2af7007950be275b75f7e603aa7ce0977e087a8d4"
  end
  on_intel do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_amd64.tar.gz"
    sha256 "a9f2f65d6817770d09e29d594056703ba4a74e861276d0f1b32a3999a8eedc2f"
  end

  def install
    bin.install "tick"
  end

  test do
    assert_match "tick", shell_output("#{bin}/tick")
  end
end
