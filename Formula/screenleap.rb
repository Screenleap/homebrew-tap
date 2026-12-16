class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.35/screenleap-darwin-arm64-0.1.35.tgz"
      sha256 "98f294a64c196690fe6fd04e5b87fb9ee2cad8119e2c7b3df80a6b1358fa34a2"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.35/screenleap-darwin-x64-0.1.35.tgz"
      sha256 "74ca702730ad5de0f5f657bec8ffeebbc7bf89400b47d225d6176f49fb3ec204"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.35/screenleap-linux-arm64-0.1.35.tgz"
      sha256 "1428e97047bf505ac18b0f2c2d8f7a029bf284356ca0179e81217616cfaeda5c"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.35/screenleap-linux-x64-0.1.35.tgz"
      sha256 "38742a2824c63757ff7d20ab74b09ad96a94fee601356cdc1e5b7d903e25203c"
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
