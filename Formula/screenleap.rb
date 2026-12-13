class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.32/screenleap-darwin-arm64-0.1.32.tgz"
      sha256 "1782754308ce5b4f06f94b661ab476154159ccffa6faa92f57f3616ad04e9d78"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.32/screenleap-darwin-x64-0.1.32.tgz"
      sha256 "3963c6648f07daff51dad107599798342afc0766f42dd02f4fb7e669c82444c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.32/screenleap-linux-arm64-0.1.32.tgz"
      sha256 "e31fe93a03e91fd84c8ff9eebae058da992d3022ed1d63d50235cdcabd35ab1f"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.32/screenleap-linux-x64-0.1.32.tgz"
      sha256 "ad2889610646b73980d397b983e249eb39eee1b0a3b36ddb27cb8d6033678824"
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
