class Ledger < Formula
  desc "Keep a project's design record: decisions, questions, findings and experiments"
  homepage "https://github.com/leeovery/ledger"
  license "MIT"
  version "0.13.2"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_arm64.tar.gz"
    sha256 "b4fdc33f3d877b5e40f8022bc921a5c7ebce00c5f83cc3a2fcff2a656ee681aa"
  end
  on_intel do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_amd64.tar.gz"
    sha256 "416c38753931ae69ef200a97231729045d068c57ead1efe39cd16298b6dd02b2"
  end

  def install
    bin.install "ledger"
  end

  test do
    assert_match "ledger version #{version}", shell_output("#{bin}/ledger --version")
  end
end
