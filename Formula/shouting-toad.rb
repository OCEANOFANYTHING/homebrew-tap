class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.0.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.0.0/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "843bcafc02dc5cecddb552d1477dde0eb2415e3da925b53d352a2fc656468f63"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.0.0/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "26ec7ef431f6382c95f33aad8db845052326081aa9b00d5f0dcb6544a839656b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.0.0/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34615f4c04145a07422b656c7d16cc11584e634d258db60a7e23eac0be099e8f"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
