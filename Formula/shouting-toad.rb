class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.1.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.1.1/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "7de8465e7235e015fb7e1984fb0d3992a250796f0ef92e6300edb01341e27f0d"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.1.1/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "0b4d32c4e9ca60405554ea020a4c431ab5c2b49038e70af80aac8713d0986cbe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.1.1/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4704a538bb2d00fa2ed807026955095e78781ce38d97ab241f157b035dc3dffd"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
