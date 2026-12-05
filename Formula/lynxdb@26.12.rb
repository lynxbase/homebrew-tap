class LynxdbAT2612 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "26.12.2.9"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.2.9-stable/lynxdb-26.12.2.9-darwin-arm64.tar.gz"
      sha256 "2959a98a7c8935370e831396f14c67e2c0598d733a9ac6c7fde5957404f397f7"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.2.9-stable/lynxdb-26.12.2.9-darwin-amd64.tar.gz"
      sha256 "dfc3115822b78e2990b3af4c96ec8be191b562d0122f511722230f9a6758ce36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.2.9-stable/lynxdb-26.12.2.9-linux-arm64.tar.gz"
      sha256 "8b5ab416e7f6e6985a770159536e01ede9a75f98e0e77ba19961a4fb7cfe0a29"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.2.9-stable/lynxdb-26.12.2.9-linux-amd64.tar.gz"
      sha256 "9dccbc73f8513d6313724e5a65c70cdbc897bdd8c8065f2602496f0c52b48839"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
