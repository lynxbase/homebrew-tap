class LynxdbAT2612 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "26.12.7.24"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.7.24-stable/lynxdb-26.12.7.24-darwin-arm64.tar.gz"
      sha256 "77206cabbf28486049637e3d4f229b62f6d5c39e6dd5e1b7677a3ed8bf9e3f1e"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.7.24-stable/lynxdb-26.12.7.24-darwin-amd64.tar.gz"
      sha256 "5524284087987795adedaf830fb37d7113bc503007ebd3d218586b9ed18e4f9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.7.24-stable/lynxdb-26.12.7.24-linux-arm64.tar.gz"
      sha256 "87079267453de21e7200b16d5e1ded2784ff279985d4eea1492ca7ff339e4d86"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.7.24-stable/lynxdb-26.12.7.24-linux-amd64.tar.gz"
      sha256 "7b6eee8e4225be5c10003a804d1efa6c1c751a0a9f2ebb3cbc961d81682fc8b0"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
