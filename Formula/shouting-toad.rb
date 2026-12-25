class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.4.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.4.1/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "b56f11ff581e44fb73bde96c643042c887b3c765b2198fb550ab675738c09e19"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.4.1/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "6e81b0f6cc3ccfc34ed7d81351f23e69afea7e8ff4a7327484cc5fcdba1915c1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.4.1/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "984b3b459005830cfa7a8a32229faee12e715f73fbb0fe976e5151e1ced5019d"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
