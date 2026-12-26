class LynxdbAT2612 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "26.12.6.17"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.6.17-stable/lynxdb-26.12.6.17-darwin-arm64.tar.gz"
      sha256 "e0b6aa06784bad37ed38552404481c4c3e6c8f46f63bbf7cd1ec41b3859efc51"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.6.17-stable/lynxdb-26.12.6.17-darwin-amd64.tar.gz"
      sha256 "7cc0e37d011e03fd84844dd945249757d3871bf8aa05f9a57ac0e3eff4f1151a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.6.17-stable/lynxdb-26.12.6.17-linux-arm64.tar.gz"
      sha256 "e5ce24a4474d79c98fff88633c7f94827df87dc4aea016f5ed5d5d012a1ffa1c"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.6.17-stable/lynxdb-26.12.6.17-linux-amd64.tar.gz"
      sha256 "4f3bebc1d7e2fce71ad3609e22fa92077b8600b210951462b96782bbc3b71acd"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
