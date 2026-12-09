class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.21/screenleap-darwin-arm64-0.1.21.tgz"
      sha256 "6c989bf96d78f45cb1bfb33b7eb80ab680eec9ec6d9fefaf5abdd29509610a2e"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.21/screenleap-darwin-x64-0.1.21.tgz"
      sha256 "bd858ed66f44744b715f41b62af478c5923a11968a15b39aa028c3b8489a80f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.21/screenleap-linux-arm64-0.1.21.tgz"
      sha256 "f5de46413e1de3fe70dfd1fbf5492a3ad2b794e511eeeade6883e16afd11ac9b"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.21/screenleap-linux-x64-0.1.21.tgz"
      sha256 "4e356face63af29e53175f91da9d90a40d484e1621bb169d705484900f092f90"
    end
  end

  def install
    bin.install "bin/screenleap"
  end

  def caveats
    <<~EOS
      Run screenleap setup to add the screenleap skill to your coding agents.
    EOS
  end

  test do
    assert_match "build version: npm-#{version}", shell_output("#{bin}/screenleap version")
  end
end
