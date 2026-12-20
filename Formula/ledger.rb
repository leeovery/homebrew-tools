class Ledger < Formula
  desc "Keep a project's design record: decisions, questions, findings and experiments"
  homepage "https://github.com/leeovery/ledger"
  license "MIT"
  version "0.11.0"

  depends_on :macos

  on_arm do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_arm64.tar.gz"
    sha256 "d77287e23e1b393360ce007626e43866bcd1603c5711ad36cdf2cda21b9e24d2"
  end
  on_intel do
    url "https://github.com/leeovery/ledger/releases/download/v#{version}/ledger_#{version}_darwin_amd64.tar.gz"
    sha256 "7ef42a7e730a4e7879054cb9aeab4659aebc319702152367925c5c37c38238e4"
  end

  def install
    bin.install "ledger"
  end

  test do
    assert_match "ledger version #{version}", shell_output("#{bin}/ledger --version")
  end
end
