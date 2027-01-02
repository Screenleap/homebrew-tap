class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.45/screenleap-darwin-arm64-0.1.45.tgz"
      sha256 "4452ba853de9b3d075aed3f64b3f071b37808e30fed01607a4c65447c1fc379e"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.45/screenleap-darwin-x64-0.1.45.tgz"
      sha256 "abe2deba72d99cd334391fdf98bd1583e5d1265d7b5dbafe47a3e986b80ed4f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.45/screenleap-linux-arm64-0.1.45.tgz"
      sha256 "182a933ce28b5ca18c54b11b334fc3264ad80de103547704e6f53c75d256001c"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.45/screenleap-linux-x64-0.1.45.tgz"
      sha256 "0d63db6d8152f5c9658a9ef6cb9f255fe38de7602e8a3c1423650b2b59316468"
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
