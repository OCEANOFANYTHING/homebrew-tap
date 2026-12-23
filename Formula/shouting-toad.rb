class ShoutingToad < Formula
  desc "SEO crawler that audits websites, as a desktop app and a command"
  homepage "https://ndcompany.in/open-source/shoutingtoad"
  version "1.3.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.3.0/shouting-toad-aarch64-apple-darwin.tar.gz"
      sha256 "071b641ee1a5b0ebc929070edd3fc8b93a8f1181ae302490e11bd707a917401c"
    end
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.3.0/shouting-toad-x86_64-apple-darwin.tar.gz"
      sha256 "3d6951c7b65a0487449810b5a99cf6df701e4dc83299c026fc5ad3254039d726"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NDcompany/ShoutingToad/releases/download/v1.3.0/shouting-toad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ab8bdd9494ea788d69c6e385c3536059dee1d2b8da8a2978fc0f8874ab174d3"
    end
  end

  def install
    bin.install "shouting-toad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shouting-toad --version")
  end
end
