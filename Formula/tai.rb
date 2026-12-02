class Tai < Formula
  desc "Cross-platform terminal AI assistant with guarded command execution"
  homepage "https://tai.ippa.se"
  version "3.2.0"

  on_macos do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.2.0/tai_3.2.0_darwin_arm64.tar.gz"
      sha256 "830fe750631513ecc99b3f8c7d1e8cbe0e951da51b805793dd28f66967a40941"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.2.0/tai_3.2.0_darwin_x64.tar.gz"
      sha256 "fcac7f449636258e82bbae27bc34e86f0e6ca62c6cbd3fe7f23905f84d983e90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.2.0/tai_3.2.0_linux_arm64.tar.gz"
      sha256 "a8a7e30b60fabb183462eba810801b197d33cdecef1c02210efef69a295395e8"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.2.0/tai_3.2.0_linux_x64.tar.gz"
      sha256 "5e5800b8c5a8745f40cc2c1b19b764fd073f25e499337fbb053a8c9f87f4d7cb"
    end
  end

  def install
    bin.install "tai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tai --version")
  end
end
