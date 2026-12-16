class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.37/screenleap-darwin-arm64-0.1.37.tgz"
      sha256 "ea5b03aba4bd28c01365b6e0adacc48b8ebe5c86a6dcbd27ccebe62b1d65d5aa"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.37/screenleap-darwin-x64-0.1.37.tgz"
      sha256 "f7661afdfe1716eab616c26a99b97942cf6203570ec2a5f3c0a38ede561b9393"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.37/screenleap-linux-arm64-0.1.37.tgz"
      sha256 "5f09b650f6381adb3a7f33ad2822cfb3c37a2ebaaaeef3c05cd47a96574bdc91"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.37/screenleap-linux-x64-0.1.37.tgz"
      sha256 "8b2b97495629abb32f50d508aa4c0151746f133cfc3aba67ecebf55210d0bb39"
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
