class Clientarmy < Formula
  desc "Manage Android emulators, iOS simulators, and browser windows"
  homepage "https://github.com/ippa/homebrew-tap"
  version "0.7.1"

  on_arm do
    url "https://github.com/ippa/homebrew-tap/releases/download/clientarmy-v0.7.1/clientarmy_0.7.1_darwin_arm64.tar.gz"
    sha256 "f07358eb7b41e2ad0526e4c184e0d350ffc5bca50988ff53669c049da92633d3"
  end

  on_intel do
    url "https://github.com/ippa/homebrew-tap/releases/download/clientarmy-v0.7.1/clientarmy_0.7.1_darwin_amd64.tar.gz"
    sha256 "b70500d9ef4ccbae8adab6ea1dfb6f61c61df409b549905d71e2025b5b8f03cd"
  end

  depends_on macos: :ventura

  def install
    prefix.install "ClientArmy.app"
    bin.install_symlink prefix/"ClientArmy.app/Contents/MacOS/ClientArmy" => "clientarmy"
  end

  def caveats
    <<~EOS
      macOS permissions now belong to ClientArmy.app. Existing standalone CLI
      grants need a one-time approval for ClientArmy in System Settings.
      After confirming it works, remove obsolete clientarmy entries there.
    EOS
  end

  test do
    ENV["NO_COLOR"] = "1"
    assert_match "ClientArmy", shell_output("#{bin}/clientarmy --help 2>&1")
    assert_match "clientarmy permissions", shell_output("#{bin}/clientarmy permissions --help 2>&1")
  end
end
