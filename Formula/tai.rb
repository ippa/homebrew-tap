class Tai < Formula
  desc "Cross-platform terminal AI assistant with guarded command execution"
  homepage "https://tai.ippa.se"
  version "3.4.1"

  on_macos do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.1/tai_3.4.1_darwin_arm64.tar.gz"
      sha256 "1701b78ca8a96796f9dd96918b1951280cb5d20aec3647cd47e3b98876855d59"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.1/tai_3.4.1_darwin_x64.tar.gz"
      sha256 "a775deac01b5fdcbd405c0ee50765b35ba54bfac588aae41fa4aaaeabaadb277"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.1/tai_3.4.1_linux_arm64.tar.gz"
      sha256 "3dfa74e1677f2bad03987a012fdd9da8307f584f8a9bf45880fb18d1559102ae"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.1/tai_3.4.1_linux_x64.tar.gz"
      sha256 "50a1575daa33a082d8cb36473c861846558e6265ef8d5f48c5dd1f0216c8894d"
    end
  end

  def install
    bin.install "tai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tai --version")
  end
end
