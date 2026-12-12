class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.28/screenleap-darwin-arm64-0.1.28.tgz"
      sha256 "971aa350be206af85cb13a5a57b9051519ccbd5f208a05bc59d20987303fa1d7"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.28/screenleap-darwin-x64-0.1.28.tgz"
      sha256 "d78756bb9952a1fa5fbbcc7580c5bf82023f4b36d0bf99d932c4b2429992bce3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.28/screenleap-linux-arm64-0.1.28.tgz"
      sha256 "1f318304763188fdc68141ed2c662ca7672dc9de437c63f55fbd442416e47b92"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.28/screenleap-linux-x64-0.1.28.tgz"
      sha256 "2fa2f4015d4ac94d5ff9277b548b50d65840ac94c245e8f96fee52506e215eeb"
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
