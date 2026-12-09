class Tai < Formula
  desc "Cross-platform terminal AI assistant with guarded command execution"
  homepage "https://tai.ippa.se"
  version "3.3.0"

  on_macos do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.3.0/tai_3.3.0_darwin_arm64.tar.gz"
      sha256 "7619d85cb9d482e783df618285c11956711aa4780160af05df6190f4058fc210"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.3.0/tai_3.3.0_darwin_x64.tar.gz"
      sha256 "ee7a227da616091372b7ee5585645be646118a704de420284024273dc53bde5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.3.0/tai_3.3.0_linux_arm64.tar.gz"
      sha256 "fc5f24e99eed2b9be1851d91c6092f17da7a1dd026434e5ca4c62af057fdc22a"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.3.0/tai_3.3.0_linux_x64.tar.gz"
      sha256 "7fca6afb3d8b63d99e4d67c9b75b63968fda3bec0e7e5d313619db14c8da7e2a"
    end
  end

  def install
    bin.install "tai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tai --version")
  end
end
