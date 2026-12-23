class LynxdbAT2612 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "26.12.4.43"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.4.43-stable/lynxdb-26.12.4.43-darwin-arm64.tar.gz"
      sha256 "8377c1b4e432c5b872cb3d3dca4fbd599a12aa22c9f88fa7077474900c9a2426"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.4.43-stable/lynxdb-26.12.4.43-darwin-amd64.tar.gz"
      sha256 "23cd232926eb6e17dc270863b74a3b5c0ad1e8d88ffa047899b7d9ce481b89cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.4.43-stable/lynxdb-26.12.4.43-linux-arm64.tar.gz"
      sha256 "93635affa125e47e20be61c8859fb5d8d4055f8156b5d0fe31522892fcb0e8c4"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.4.43-stable/lynxdb-26.12.4.43-linux-amd64.tar.gz"
      sha256 "dd9a55efac8c021c63f3bce9a0562557d1a19cc705c761d17d4d397e90820f08"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
