class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.36/screenleap-darwin-arm64-0.1.36.tgz"
      sha256 "866e8683f3c71ddaf3c7ce2cd8d712252794cb224eceff90d743b368494c9d31"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.36/screenleap-darwin-x64-0.1.36.tgz"
      sha256 "900fdcb4b19e77da76f213fa96ad4a99fccdaecee8f53db12a6056f8d7a3babb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.36/screenleap-linux-arm64-0.1.36.tgz"
      sha256 "5215f252ee03c385a5bd13ecd152f6bdd4bee764e2b2c127fd4ed5a3e79eac40"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.36/screenleap-linux-x64-0.1.36.tgz"
      sha256 "4cba65c817c379a0d8c1a604cb112a8d8ecee964a54b8e58b6f45456c6f4e75f"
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
