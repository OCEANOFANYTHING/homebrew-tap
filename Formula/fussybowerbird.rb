class Fussybowerbird < Formula
  desc "Renders and checks cover images written in HTML and SVG"
  homepage "https://github.com/NDcompany/FussyBowerbird"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.2/fussybowerbird-aarch64-apple-darwin.tar.gz"
      sha256 "fd293ce1dd28378bfb2d11cc3cb0e04af07391fe396f76c49231b54f2c7c6584"
    end
    on_intel do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.2/fussybowerbird-x86_64-apple-darwin.tar.gz"
      sha256 "2e09516782e0f100c103cf5938e37d1b5ab2874256d692c9450877819fe83c43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.2/fussybowerbird-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30c6d81d329161472394c6536a3fe30d347e0c08f6cfa2cf55e0a60e38c78c72"
    end
    on_intel do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.2/fussybowerbird-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8989af14d8802665e17201cdf9e7c0f39ef895ea1ab1cc8009dd3fd3832315de"
    end
  end

  def install
    bin.install "fussybowerbird"
  end

  def caveats
    "fussybowerbird uses the Chrome, Chromium or Edge already on your computer."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fussybowerbird --version")
  end
end
