class Clientarmy < Formula
  desc "Manage Android emulators, iOS simulators, and browser windows"
  homepage "https://github.com/ippa/homebrew-tap"
  version "0.7.2"

  on_arm do
    url "https://github.com/ippa/homebrew-tap/releases/download/clientarmy-v0.7.2/clientarmy_0.7.2_darwin_arm64.tar.gz"
    sha256 "ea6775e144443d45817187a9ab0f26c296d5ea7fadec99779ae1d8198eb78de2"
  end

  on_intel do
    url "https://github.com/ippa/homebrew-tap/releases/download/clientarmy-v0.7.2/clientarmy_0.7.2_darwin_amd64.tar.gz"
    sha256 "d343dee3b4e3ef6f2837eafee081bd92aa2bdc21dae10801c5ae9385798226be"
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
