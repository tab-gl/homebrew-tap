class Aid < Formula
  desc "Identity CLI for the Ace ID service"
  homepage "https://github.com/tab-gl/aid-cli"
  version "2.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.ace-base.cc/aid/v2.2.2/aid-aarch64-apple-darwin"
      sha256 "4f1def7b84aa72519cd2aff8e1491e21c27755491bae2a37402ba3f895e41188"
    end

    on_intel do
      url "https://dl.ace-base.cc/aid/v2.2.2/aid-x86_64-apple-darwin"
      sha256 "121d1322dc619e3f4e9b50dab0f99380a738c1ac525013d105354541e389120b"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.ace-base.cc/aid/v2.2.2/aid-aarch64-unknown-linux-gnu"
      sha256 "5363becdad00a581b092282c8c3d9ba63a0d066775a48fb5cd1f6b3817f65911"
    end

    on_intel do
      url "https://dl.ace-base.cc/aid/v2.2.2/aid-x86_64-unknown-linux-gnu"
      sha256 "e8b33150ede53915f653aa4a48bf5b02540ed08151aa70c5f1129647a6233435"
    end
  end

  def install
    bin.install Dir["aid-*"].first => "aid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aid --version")
  end
end
