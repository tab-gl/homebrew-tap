class Aid < Formula
  desc "Identity CLI for the Ace ID service"
  homepage "https://github.com/tab-gl/aid-cli"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.ace-base.cc/aid/v2.2.0/aid-aarch64-apple-darwin"
      sha256 "3f228eab2e9e3193ba0e4a33e094518d62287431219020c15b8d49039595e7e2"
    end

    on_intel do
      url "https://dl.ace-base.cc/aid/v2.2.0/aid-x86_64-apple-darwin"
      sha256 "6c693ed6f38f6c8567d4cca29482899531ae25339e8e44de5664b6148d83679c"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.ace-base.cc/aid/v2.2.0/aid-aarch64-unknown-linux-gnu"
      sha256 "78fac0822d4dbfb94b740545ebf4cd069ee1315bc6ff4b4b77bcbd71c768a014"
    end

    on_intel do
      url "https://dl.ace-base.cc/aid/v2.2.0/aid-x86_64-unknown-linux-gnu"
      sha256 "52ede94d94ff0bf7075068cc2a674386e8e2e3a2b194dd567f9a971478ba6a74"
    end
  end

  def install
    bin.install Dir["aid-*"].first => "aid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aid --version")
  end
end
