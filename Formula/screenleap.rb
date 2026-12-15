class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.33/screenleap-darwin-arm64-0.1.33.tgz"
      sha256 "2d7cd67618de2f96d93fb184a688c5963b8095c8f8dec0bfe68c8660d101ad0f"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.33/screenleap-darwin-x64-0.1.33.tgz"
      sha256 "70147604469af50c0087f5039a84056a2ef0c1ee88f10f36d5c8d6c82ab0dc34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.33/screenleap-linux-arm64-0.1.33.tgz"
      sha256 "107a0bf665260ad903e98dd9273b67859d763c921c9f33fbb05248bb8459001d"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.33/screenleap-linux-x64-0.1.33.tgz"
      sha256 "61dc0cd2635b98c1e829c4ba3f3f16ed0af83c7b291178213b974626e509e498"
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
