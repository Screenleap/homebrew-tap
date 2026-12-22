class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.38/screenleap-darwin-arm64-0.1.38.tgz"
      sha256 "f0f06081bba81367ba515473847d7222ca05dc3c806a2211f42a0663661a6ab4"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.38/screenleap-darwin-x64-0.1.38.tgz"
      sha256 "a9ab9c87b4463052a0ec3c239820c4f7911acb5c9827edf1ca41fec4039e3dd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.38/screenleap-linux-arm64-0.1.38.tgz"
      sha256 "0221d5db991afa853a8ba275f24e0215732216cc887220223d145cc2e16f9cc7"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.38/screenleap-linux-x64-0.1.38.tgz"
      sha256 "b4af12742913bdf346722fd11d137f8a4eeb790466549a7773a5ac9d736622e1"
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
