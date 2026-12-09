class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.22/screenleap-darwin-arm64-0.1.22.tgz"
      sha256 "29808804ba4c1825a134cf36cae94a74b136163aa31f2672600743f80ec1021d"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.22/screenleap-darwin-x64-0.1.22.tgz"
      sha256 "0734119e6c8984e5aa8b9d539b783436e7295e12246c41d6bd43573734311551"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.22/screenleap-linux-arm64-0.1.22.tgz"
      sha256 "994ddcfc255e0e6f4c8a1efd21cb45004c954ee23b88a312e154abd6a90b4c91"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.22/screenleap-linux-x64-0.1.22.tgz"
      sha256 "d473d47ad20fc1f8184e4cb0238f57a095f0134be4ce468cb22e1c0d9d192cf8"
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
