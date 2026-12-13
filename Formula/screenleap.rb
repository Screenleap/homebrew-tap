class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.29/screenleap-darwin-arm64-0.1.29.tgz"
      sha256 "f2185991847b4c1d6c497f29a7153abe6d8db22c513be350a456305aa85988e0"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.29/screenleap-darwin-x64-0.1.29.tgz"
      sha256 "686e1ddd5df05b02688e1cbc0e74c6e06a15df9b709b45b0dcbd54007bc626f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.29/screenleap-linux-arm64-0.1.29.tgz"
      sha256 "d2180b6cea90913ae9b5ceed5502127d68e3d5b9d5b3ceb943a979d7f6269bf6"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.29/screenleap-linux-x64-0.1.29.tgz"
      sha256 "1d9d285439f82c023d75cff2eb25184e39a7cffa50e847666f54a77ceaeadf91"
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
