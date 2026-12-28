class Ledger < Formula
  desc "Keep a project's design record: decisions, questions, findings and experiments"
  homepage "https://github.com/leeovery/ledger"
  license "MIT"
  version "0.14.0"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_arm64.tar.gz"
    sha256 "b24506647779202b9864dfc22067c61b4b59750ca57a13c0da1f4fca37a74f3f"
  end
  on_intel do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_amd64.tar.gz"
    sha256 "65f5171483cd04677f720a88f2c9af475b4f38e42e85be9cad8ca57dd8f55a09"
  end

  def install
    bin.install "ledger"
  end

  test do
    assert_match "ledger version #{version}", shell_output("#{bin}/ledger --version")
  end
end
