class Fussybowerbird < Formula
  desc "Renders and checks cover images written in HTML and SVG"
  homepage "https://github.com/NDcompany/FussyBowerbird"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.3/fussybowerbird-aarch64-apple-darwin.tar.gz"
      sha256 "e5f508c5a529c0cd5e4dc4d70ebb54c6b90ab056953dd62a08fc0128e36f64a6"
    end
    on_intel do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.3/fussybowerbird-x86_64-apple-darwin.tar.gz"
      sha256 "28926b07fa788aa51d8055a1d707c1d982efbc0ec7a3f4aa2e166ace26984e5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.3/fussybowerbird-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c56e2e79d30307288c4619976ed871212d3d02f86843f0b27dd5b0cb48267181"
    end
    on_intel do
      url "https://github.com/NDcompany/FussyBowerbird/releases/download/v0.1.3/fussybowerbird-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1bacf8c4a5fd81113c18dcb6552a4489f78054f5a22dcb0fdf04c1515f1918f"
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
