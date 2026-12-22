class Tai < Formula
  desc "Cross-platform terminal AI assistant with guarded command execution"
  homepage "https://tai.ippa.se"
  version "3.4.0"

  on_macos do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.0/tai_3.4.0_darwin_arm64.tar.gz"
      sha256 "0038ca2b98ab78708bbb1c84b63a7284755a8c31ec5dacd4ee3f2539fe80da3f"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.0/tai_3.4.0_darwin_x64.tar.gz"
      sha256 "e74bc0f7a682a23cb1d46973a56ee21382b48b13662e7c88c6511d907de04351"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.0/tai_3.4.0_linux_arm64.tar.gz"
      sha256 "83b615cd67c990f4158becd053a5c8d968de209839e36a35c8cfabb804307ec8"
    end
    on_intel do
      url "https://github.com/ippa/homebrew-tap/releases/download/tai-v3.4.0/tai_3.4.0_linux_x64.tar.gz"
      sha256 "fdd48a1e33a41995348b69cac8dbe4522f949d956bd90b47915965af5c36d179"
    end
  end

  def install
    bin.install "tai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tai --version")
  end
end
