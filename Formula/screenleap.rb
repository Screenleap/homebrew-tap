class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.30/screenleap-darwin-arm64-0.1.30.tgz"
      sha256 "5cdc68125652cf1498f582932a289e99d167d2b6d27cf3a28d568ebfc73e41e0"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.30/screenleap-darwin-x64-0.1.30.tgz"
      sha256 "6520bafad8d5ec9e6e7ce1451e9bf9a61ec9047c48284e559fe9e7651b6475f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.30/screenleap-linux-arm64-0.1.30.tgz"
      sha256 "f867292a73210928877deccb92d29b1579d452b6bed5272927c1a7d7611b1209"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.30/screenleap-linux-x64-0.1.30.tgz"
      sha256 "bf9f6e496447fc880beb5b66d6b69198e27a3dda32fcc6a953b34f388df27f29"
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
