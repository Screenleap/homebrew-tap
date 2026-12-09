class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.20/screenleap-darwin-arm64-0.1.20.tgz"
      sha256 "3e94032516a5b34c31ba76e9c1d4cf2710c14f104ce1644bf264a3ea0651da39"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.20/screenleap-darwin-x64-0.1.20.tgz"
      sha256 "c5c78cc7c5f9a43aac5d654a58586432da6257705071999669b722671e1fa19c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.20/screenleap-linux-arm64-0.1.20.tgz"
      sha256 "2be7ec722f88891ba5c281bc19c3e1ede17312032f37740ce2f0381ccad67d02"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.20/screenleap-linux-x64-0.1.20.tgz"
      sha256 "ed100b805357bc7431466c8736d105a7bd556d66a269a56aa9eabc72a5ec956f"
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
