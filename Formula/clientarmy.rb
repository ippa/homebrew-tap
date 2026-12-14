class Clientarmy < Formula
  desc "Manage Android emulators, iOS simulators, and browser windows"
  homepage "https://github.com/ippa/homebrew-tap"
  version "0.7.3"

  on_arm do
    url "https://github.com/ippa/homebrew-tap/releases/download/clientarmy-v0.7.3/clientarmy_0.7.3_darwin_arm64.tar.gz"
    sha256 "a9e75df8a243159d49b8ac36658642b53fc86beaa397ac1cc7c5df734639ec43"
  end

  on_intel do
    url "https://github.com/ippa/homebrew-tap/releases/download/clientarmy-v0.7.3/clientarmy_0.7.3_darwin_amd64.tar.gz"
    sha256 "c50e6d03c838dd24a60b9a977283ca86a3d8fca73b57d2b62d88439269e741be"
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
