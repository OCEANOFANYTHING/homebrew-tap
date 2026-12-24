class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.3.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.3.1/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "8ab070bd56f01904a27b90a3578b5940a90f505245018b976eea59c573a68317"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.3.1/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "2422f09c621d5a1251f0a5ffcd3c0623ed0f42efa6741292f6e161c3fefb6084"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.3.1/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6dcd6d6440b9048a104e8b35bd9c7feef3e8c9b33bb6a2e0f631b78892e7ff89"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
