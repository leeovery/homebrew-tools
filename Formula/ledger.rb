class Ledger < Formula
  desc "Keep a project's design record: decisions, questions, findings and experiments"
  homepage "https://github.com/leeovery/ledger"
  license "MIT"
  version "0.7.0"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_arm64.tar.gz"
    sha256 "b71485a9ebb8e474dd3103c95f2bfee50678531940be43f53c4d7f53701eaabf"
  end
  on_intel do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_amd64.tar.gz"
    sha256 "d40fc3ffd5fec9dcac80b196e2e5533f694caf8eea449b40790e8003d779ed22"
  end

  def install
    bin.install "ledger"
  end

  test do
    assert_match "ledger version #{version}", shell_output("#{bin}/ledger --version")
  end
end
