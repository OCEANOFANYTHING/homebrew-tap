class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.5.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.5.0/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "3c6215d4ad3eac0dcc8b734573836a142c28bf9c705089493e84a412d38966a6"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.5.0/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "a12b46beb098ea70e200ce402c8435aa54208b87cb30c5e839150862de25b317"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.5.0/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f17bc176d1bb651735051eb3c47779b871c92890fc8eee23922ec0a0515ab9c"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
