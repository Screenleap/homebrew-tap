class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.44/screenleap-darwin-arm64-0.1.44.tgz"
      sha256 "42b8681541b5b4632f5e2330ade79bd284623b4cb1c3845a1bf10fe5d6462c81"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.44/screenleap-darwin-x64-0.1.44.tgz"
      sha256 "a6160a86b017cbf011425ee0da0f4eaf004d9f49303e21730e0aa768bf1fb05f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.44/screenleap-linux-arm64-0.1.44.tgz"
      sha256 "fa6af11b8f48846e66d9bade13b701810e67f67e5c55c0f2f4232f816540364b"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.44/screenleap-linux-x64-0.1.44.tgz"
      sha256 "7477cc3f620f8cc23a3261ae77dba7e64dd1963f7dd555c3a5e154d67dcbc60d"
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
