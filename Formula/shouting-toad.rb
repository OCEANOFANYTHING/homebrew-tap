class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.4.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.4.0/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "f578d743eb2cb509dff03c4ba28e156150061b7eee9bfad855651fa2cd7fb546"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.4.0/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "1b44c1f4872237b24fc11402ee937e324dae23e5607cce80a4b2f4f731e2dd33"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.4.0/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3a28d2acba276f4125f8762692fd8f8196993dc2c737ffc2f2f53e288b7bc9a"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
