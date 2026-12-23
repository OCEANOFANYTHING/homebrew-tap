class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.2.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.2.0/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "93e4141454540401a65907cd262476ebabde801b8881ee7d6ae7d47c37d5afdb"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.2.0/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "508feaf4bc96ef4a6582676e162cc88bba21e250e6273939d2156c418d46cd89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.2.0/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1044ed337a878888ebdee600ae52012fd3183e2990de46004968df573211e8f9"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
