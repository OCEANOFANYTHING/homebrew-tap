class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.5.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.5.1/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "bfa0dd9425bb7fe7054a9d979db4c54acfa7fa6a70649558c16dcd8feb8737ec"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.5.1/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "d008e04c488d24772cdf8983ef2e9a43ce444b6a9acc4e916ad480d7860c0bc4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.5.1/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7758e1ca1f97b7f6e3482b5277e140f904c8e4d715fb99e98f053cc4004041b7"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
