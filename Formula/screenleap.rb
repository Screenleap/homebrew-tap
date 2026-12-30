class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.43/screenleap-darwin-arm64-0.1.43.tgz"
      sha256 "ca0f43d1cbd4e722dea81a7a98228be4187611d28d6de0294f2388dbf36abfd9"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.43/screenleap-darwin-x64-0.1.43.tgz"
      sha256 "f171cfe43b16eab746dc00af9a2215d0eaf1b4884647babbe8dc62de572583d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.43/screenleap-linux-arm64-0.1.43.tgz"
      sha256 "671673a8d54732245fea33317faa2d630c6c8bb9fe3aa253769cc688aacb62c9"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.43/screenleap-linux-x64-0.1.43.tgz"
      sha256 "3dd59d452940e3bc1ec8ceeda6d981c307fd709773351e78a1c04cc618fae31e"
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
