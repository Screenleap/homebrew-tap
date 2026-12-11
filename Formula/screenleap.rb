class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.25/screenleap-darwin-arm64-0.1.25.tgz"
      sha256 "1eab0ae9625b97c3ef3c4bd23769eb56eca1823824fc80e63fc100c68bbe7112"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.25/screenleap-darwin-x64-0.1.25.tgz"
      sha256 "484ac9ba194f1009b77096f012feca1fad069f5463c93c5a8e39a6edfe53d256"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.25/screenleap-linux-arm64-0.1.25.tgz"
      sha256 "53de8547f20f6d508b3c0319b9c1e386749b3f35325c65717c588d51b2831e40"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.25/screenleap-linux-x64-0.1.25.tgz"
      sha256 "a15db0e042fe6c0eddf80984d3f957e48b38533911ba78215b7480d8eb1a5270"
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
