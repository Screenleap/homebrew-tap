class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.27/screenleap-darwin-arm64-0.1.27.tgz"
      sha256 "0689ec527cf6f72e2677b1095a19a3c9a4cc3bcc4470fc3c9845f07337366e7c"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.27/screenleap-darwin-x64-0.1.27.tgz"
      sha256 "b3b17933b7da0210920de7a06a563ed72424ff51a0ba550b3168db755865ecdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.27/screenleap-linux-arm64-0.1.27.tgz"
      sha256 "8c9bc1d1a554c591c39e7cb1b8fa37c45719b48e6a584ddad43ff5bcb97b144c"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.27/screenleap-linux-x64-0.1.27.tgz"
      sha256 "9304972a100c84964a981b1c0a1ef6ae6ac6314d6dba4d3bc64098178283060f"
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
