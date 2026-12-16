class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.34/screenleap-darwin-arm64-0.1.34.tgz"
      sha256 "ad188528ba947afa04164eaf27f7e710aeeff70f75315feea2aef1523d89ad17"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.34/screenleap-darwin-x64-0.1.34.tgz"
      sha256 "5dfd1ea736e67fa4360eab29c767579dadb7a07893515ed947805a053871f570"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.34/screenleap-linux-arm64-0.1.34.tgz"
      sha256 "9923dccbf3c3111c639af5ee1bdd4cfb370e570a583a277ad6ae69fc77fa02c8"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.34/screenleap-linux-x64-0.1.34.tgz"
      sha256 "9e0b540614e540094b9f5aabb1c93a008cda4b80385b12ca1720be9e879887be"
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
