class Tick < Formula
  desc "Priority-based task scheduling CLI"
  homepage "https://github.com/leeovery/tick"
  version "0.6.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_arm64.tar.gz"
    sha256 "f29c41641ac3d038e27e3029397b29f919cf9aa554681ef5bb9278a5535ec2db"
  end
  on_intel do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_amd64.tar.gz"
    sha256 "e7d605a677b1cd6d66829e15b6301ad323a552b5908dcf8501ac9243a5599bd5"
  end

  def install
    bin.install "tick"
  end

  test do
    assert_match "tick", shell_output("#{bin}/tick")
  end
end
