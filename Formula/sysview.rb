class Sysview < Formula
  desc "System stats in the terminal, a web dashboard and Prometheus metrics"
  homepage "https://oceanofanything.github.io/sysview/"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.1/sysview-mac-universal"
      sha256 "9c409fe2808a6cb24d6104b13534a76842a484732ba549b076b58c61064bbeb3"
    end
    on_intel do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.1/sysview-mac-universal"
      sha256 "9c409fe2808a6cb24d6104b13534a76842a484732ba549b076b58c61064bbeb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.1/sysview-linux-aarch64-musl"
      sha256 "c07c6c1d8c75202a37c31b84aff5d2c374753752c88a86cbd61a168da8c67994"
    end
    on_intel do
      url "https://github.com/OCEANOFANYTHING/sysview/releases/download/v0.5.1/sysview-linux-x86_64-musl"
      sha256 "a1988d61b32050315140a737c58fcd77df89fa63b28bda8a469a865582322619"
    end
  end

  def install
    bin.install Dir["sysview*"].first => "sysview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sysview --version")
  end
end
