class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.42/screenleap-darwin-arm64-0.1.42.tgz"
      sha256 "f63c9aa5f863bf1dfe2d6b936b2072255a96f6acd375a016766c5e9788f2e9c1"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.42/screenleap-darwin-x64-0.1.42.tgz"
      sha256 "f9c28d922a2f39d750ecb306f9d91d8ca6ef30ee9f05a19c67ecc6f463d0b56f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.42/screenleap-linux-arm64-0.1.42.tgz"
      sha256 "23dadcc5d2a304b7d31c405cdbd399f1a17fdd910df41a4d19caa21418851cd2"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.42/screenleap-linux-x64-0.1.42.tgz"
      sha256 "5cedf676b75dd1e71efbb41455f20c0b8c2da5addf28f73eaef8c049e755c752"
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
