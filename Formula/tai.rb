class Tai < Formula
  desc "Cross-platform terminal AI assistant with guarded command execution"
  homepage "https://tai.ippa.se"
  version "3.1.0"

  on_macos do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.1.0/tai_3.1.0_darwin_arm64.tar.gz"
      sha256 "4f5ad26569a884e7f2e295fa62e71fc1cf9d077f45d117a73450d212fd6cb229"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.1.0/tai_3.1.0_darwin_x64.tar.gz"
      sha256 "949d5c12d7de95879c4dd197a66b5ff70a6a6dc3f0d6cdef7341f0f6aec86b1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.1.0/tai_3.1.0_linux_arm64.tar.gz"
      sha256 "1d4eb8ef4bbf0aef7c548ddda2fc572aac4eecb700c141464e8d959c71065715"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.1.0/tai_3.1.0_linux_x64.tar.gz"
      sha256 "82300b24e765778a880b555c93f8a77d1c92ba0da305d0625da3bd088a4d0e4b"
    end
  end

  def install
    bin.install "tai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tai --version")
  end
end
