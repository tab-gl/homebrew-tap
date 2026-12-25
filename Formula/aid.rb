class Aid < Formula
  desc "Identity CLI for the Ace ID service"
  homepage "https://github.com/tab-gl/aid-cli"
  version "2.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.ace-base.cc/aid/v2.2.1/aid-aarch64-apple-darwin"
      sha256 "f08373ac643cde8a0eb279807443a855a459e2f2e34ca7ce3ea6727aa6819a1e"
    end

    on_intel do
      url "https://dl.ace-base.cc/aid/v2.2.1/aid-x86_64-apple-darwin"
      sha256 "a6db5ced4ec675cd7070301044eefc74438ffce893064a1a8cf6079637ecbdc8"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.ace-base.cc/aid/v2.2.1/aid-aarch64-unknown-linux-gnu"
      sha256 "9d5fb516a34b330d07c5bf026ea9ca78f25bbadfadbecc3886e929661a9311a4"
    end

    on_intel do
      url "https://dl.ace-base.cc/aid/v2.2.1/aid-x86_64-unknown-linux-gnu"
      sha256 "72592042c971995489c1f6c619eba0262061c2ccaa47ba50dd866f34b80d3ce3"
    end
  end

  def install
    bin.install Dir["aid-*"].first => "aid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aid --version")
  end
end
