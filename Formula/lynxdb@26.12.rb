class LynxdbAT2612 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "26.12.1.106"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.1.106-stable/lynxdb-26.12.1.106-darwin-arm64.tar.gz"
      sha256 "6c7476aaf2f2f11cfcaa90b054e955ad7af5ae9c1589b3ade6427ceb9e223b64"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.1.106-stable/lynxdb-26.12.1.106-darwin-amd64.tar.gz"
      sha256 "4bdbe0f89da3fec55d15fab89031d1402f343de773150de8c106078b937bc9d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.1.106-stable/lynxdb-26.12.1.106-linux-arm64.tar.gz"
      sha256 "66383a7677cac297d6c5d48800ac2d304c6afab7e36dc7c0bfd8f5c7105f43c6"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.1.106-stable/lynxdb-26.12.1.106-linux-amd64.tar.gz"
      sha256 "ac298e19d6310d0e594f301d9c675ada3f5a852d08921be69b4188ae8c0a21ce"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
