class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.40/screenleap-darwin-arm64-0.1.40.tgz"
      sha256 "427a2aa0500365af54a955d66e98b7402f830a7eef59721ad077fb7f36b78af5"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.40/screenleap-darwin-x64-0.1.40.tgz"
      sha256 "27b0fc79a54364b09379a28acfaff0156459b119d7eb3b50340d9596540c4f01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.40/screenleap-linux-arm64-0.1.40.tgz"
      sha256 "9ff4f066ea273065e71d1b2fbc23ee567f7006fb766eb8c88b2598618ae99cba"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.40/screenleap-linux-x64-0.1.40.tgz"
      sha256 "c5ed13e5c08d17db65e8f264456bd8d8c3fd736f2dea93e5ae269b1d2513bfc6"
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
