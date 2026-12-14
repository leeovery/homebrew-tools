class Ledger < Formula
  desc "Keep a project's design record: decisions, questions, findings and experiments"
  homepage "https://github.com/leeovery/ledger"
  license "MIT"
  version "0.4.1"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_arm64.tar.gz"
    sha256 "71d13494c3958af90f3f245516ba05d74bdfe50af880f14af3e314267e12e984"
  end
  on_intel do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_amd64.tar.gz"
    sha256 "a780cc4f07f6df43b4e6d83e940b28e45bf73f5dad350997b8e2762e3955a9c6"
  end

  def install
    bin.install "ledger"
  end

  test do
    assert_match "ledger version #{version}", shell_output("#{bin}/ledger --version")
  end
end
