class LynxdbAT271 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "27.1.1.16"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v27.1.1.16-stable/lynxdb-27.1.1.16-darwin-arm64.tar.gz"
      sha256 "9c845531be672e64ca2523debf7bbd954d37c97223fd9ec21e732da55f627a9e"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v27.1.1.16-stable/lynxdb-27.1.1.16-darwin-amd64.tar.gz"
      sha256 "026337d6f4b7c789a297244d53116ef7babe460d2e59d000fb24fea022658cc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v27.1.1.16-stable/lynxdb-27.1.1.16-linux-arm64.tar.gz"
      sha256 "0028b340d7f6d9d3376d029927107c99506896ab6c085dfb0492a88ab161d30c"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v27.1.1.16-stable/lynxdb-27.1.1.16-linux-amd64.tar.gz"
      sha256 "7ef60efd3e64a97c17cf2d58d1580d0e47072dd1e53c2ea724168de7c2a65d25"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
