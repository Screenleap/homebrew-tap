class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.41/screenleap-darwin-arm64-0.1.41.tgz"
      sha256 "3dfab98afd859261db603a7a2c964987bda89f1ece8d9b02cdb34aaa5e02c859"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.41/screenleap-darwin-x64-0.1.41.tgz"
      sha256 "987cca7238ab3e9ebadcaf5eb53a4dfda3f57b37d04f89a2f037b1c202e84abf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.41/screenleap-linux-arm64-0.1.41.tgz"
      sha256 "6ed7eac37c1d73a20de7ce8e8c42db25736e2f5b71ba9596c1a95297cabd96c6"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.41/screenleap-linux-x64-0.1.41.tgz"
      sha256 "7292563b6559e68fd5638cac064b869209d88454686af52998566f1261c44d12"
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
