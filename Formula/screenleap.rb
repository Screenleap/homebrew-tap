class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.39/screenleap-darwin-arm64-0.1.39.tgz"
      sha256 "a0fa616620fa461b27583ea07e834a9f8cf01acb317043a92fe9dd6cd8c5afde"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.39/screenleap-darwin-x64-0.1.39.tgz"
      sha256 "7d78bf0547f59a88886d559c0b55adbfc1d09c591f710fc06d80def152a45412"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.39/screenleap-linux-arm64-0.1.39.tgz"
      sha256 "af356e810a2091d8b8a3377b2043e2d8910adc59f8eea5ce67214b7365ea9dee"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.39/screenleap-linux-x64-0.1.39.tgz"
      sha256 "ea3be1a15e1afe0b12204d5a7d2e392adfb41cadc6458df9a3f0fd1a00be5e47"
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
