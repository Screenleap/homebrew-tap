class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.19/screenleap-darwin-arm64-0.1.19.tgz"
      sha256 "d81cc6812b1b570fd5870f80bff8737fbb9bbf7cdcf30554eb86f8b6810b1d7b"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.19/screenleap-darwin-x64-0.1.19.tgz"
      sha256 "f8d591c65bc6cb2da565025cb5efe6dc6e82df7ec4eb4892e3f002e4eff257c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.19/screenleap-linux-arm64-0.1.19.tgz"
      sha256 "c7c75486203eac599e7cb9894685badcfa0dfbc9489496167393df12bfc95780"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.19/screenleap-linux-x64-0.1.19.tgz"
      sha256 "e6cc5497e62872ffbf225ae0e774b2fb3d83e344bf38e3912c743759e0ab49fc"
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
