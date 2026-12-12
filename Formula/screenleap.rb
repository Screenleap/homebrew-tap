class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.26/screenleap-darwin-arm64-0.1.26.tgz"
      sha256 "b47fef8e8172dd8fccc0d20b6d3657ffd361e849fd0ac3c4f7fd6156595601d5"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.26/screenleap-darwin-x64-0.1.26.tgz"
      sha256 "2588b1abce26c182d3b4f767975f1a47d5180029f9120480b0626396142b2c0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.26/screenleap-linux-arm64-0.1.26.tgz"
      sha256 "9cc14142eeede411419d7bd5c312958286ef3d69a629e3d88bc2c77f2bfd1348"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.26/screenleap-linux-x64-0.1.26.tgz"
      sha256 "0122fbd6c3224448a83dce0ef4885368b0c3e2eee0f3feb5f1d7d5f56c844c7f"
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
