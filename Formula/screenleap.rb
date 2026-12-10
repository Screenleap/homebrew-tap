class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.23/screenleap-darwin-arm64-0.1.23.tgz"
      sha256 "5673cb461c793bb1f2d71a8896dede315db2dbd6c1b411c41b844d6318c23a32"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.23/screenleap-darwin-x64-0.1.23.tgz"
      sha256 "b0a15aec312a97619ea4c42bec2bd4729943ee0bea7b8fbb954a6252d3e438c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.23/screenleap-linux-arm64-0.1.23.tgz"
      sha256 "ca2e75c39f5446c7047afe332ec0c1923cd267cdd650b1d6332c50edd5d00234"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.23/screenleap-linux-x64-0.1.23.tgz"
      sha256 "d28809ce241fba830c05eceb27c1239a709098e989c64fa76a4f09fec1a3a137"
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
