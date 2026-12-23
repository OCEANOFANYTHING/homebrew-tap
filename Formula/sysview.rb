class Sysview < Formula
  desc "System stats in the terminal, a web dashboard and Prometheus metrics"
  homepage "https://oceanofanything.github.io/sysview/"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.2/sysview-mac-universal"
      sha256 "e0dcced5ea77dbce29e41957417cc9677d0b5aa7af61c1c77fc06fe5584c8c69"
    end
    on_intel do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.2/sysview-mac-universal"
      sha256 "e0dcced5ea77dbce29e41957417cc9677d0b5aa7af61c1c77fc06fe5584c8c69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.2/sysview-linux-aarch64-musl"
      sha256 "c61c887a106ad61d06bf91f7e327757dd37d6e74d163a7c13b09ad1593c01fde"
    end
    on_intel do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.2/sysview-linux-x86_64-musl"
      sha256 "a358d9b1727ce6356f2312011e3a4f1921b00a9f2a91636f99d56338c9db4b16"
    end
  end

  def install
    bin.install Dir["sysview*"].first => "sysview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sysview --version")
  end
end
