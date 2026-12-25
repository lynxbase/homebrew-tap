class LynxdbAT2612 < Formula
  desc "Log analytics database in one binary, queried with OpenSearch PPL"
  homepage "https://lynxdb.org"
  version "26.12.5.80"
  license "Apache-2.0"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.5.80-stable/lynxdb-26.12.5.80-darwin-arm64.tar.gz"
      sha256 "5b33e191f3ac98889c24282dce8fea661b9b2804f1b4d1b6bac68a091cc648f3"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.5.80-stable/lynxdb-26.12.5.80-darwin-amd64.tar.gz"
      sha256 "15d9033c3ac88b636e6ae20eb43c5fb56f1ca38be0247e189aca3c8b663c79d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.5.80-stable/lynxdb-26.12.5.80-linux-arm64.tar.gz"
      sha256 "7158cd65ba0728d35caf03fc71f4dc47950007cb95082f06d5b96e4d279cb96f"
    end
    on_intel do
      url "https://github.com/lynxbase/lynxdb/releases/download/v26.12.5.80-stable/lynxdb-26.12.5.80-linux-amd64.tar.gz"
      sha256 "673d09f5a14c5d2769b12e53d627e74bd1fad3152dd3906a04afece25d08e10d"
    end
  end

  def install
    bin.install "lynxdb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxdb version --short").strip
  end
end
