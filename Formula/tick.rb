class Tick < Formula
  desc "Priority-based task scheduling CLI"
  homepage "https://github.com/leeovery/tick"
  version "0.5.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_arm64.tar.gz"
    sha256 "bba15739291d384749bc84ada1387476242967830da47b2b0419c0c25bae3d7a"
  end
  on_intel do
    url "https://github.com/leeovery/tick/releases/download/v#{version}/tick_#{version}_darwin_amd64.tar.gz"
    sha256 "eb7e62aeae9f0c68209630722fbe6dce05ef648a37ee59b119f1191cde779aa4"
  end

  def install
    bin.install "tick"
  end

  test do
    assert_match "tick", shell_output("#{bin}/tick")
  end
end
