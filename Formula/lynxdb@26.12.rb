class LynxdbAT2612 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "26.12.3.29"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.3.29-stable/lynxdb-26.12.3.29-darwin-arm64.tar.gz"
      sha256 "912cb3fcf6d0a692bf1a627e63db4b57a79113277074ca230a524a7648b0f778"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.3.29-stable/lynxdb-26.12.3.29-darwin-amd64.tar.gz"
      sha256 "e35cea6af511efc3b4b35c29473436de4e3583b1a51f4e8e96664db9ffff87cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.3.29-stable/lynxdb-26.12.3.29-linux-arm64.tar.gz"
      sha256 "c94f61254a35f6d8689eb3fba57ff2b4db2693139af20d573826435fe4873f24"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.3.29-stable/lynxdb-26.12.3.29-linux-amd64.tar.gz"
      sha256 "577441e229a080613eda3fa84d609b80f1c6661329e900b5f14678dbc851ade1"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
