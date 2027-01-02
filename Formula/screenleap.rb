class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.46/screenleap-darwin-arm64-0.1.46.tgz"
      sha256 "53747c5cbee75dd9011a713a2888b6769c276ae1058191304f21a5776634d759"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.46/screenleap-darwin-x64-0.1.46.tgz"
      sha256 "62b548fa1188d63206c19101dc91598b6a06bcd25e66f9f1f4dd1c9cfa2096d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.46/screenleap-linux-arm64-0.1.46.tgz"
      sha256 "4edfce15a6f1795b08c6ea176004ae62757bc29a1969feb48ae87e1edd87e05a"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.46/screenleap-linux-x64-0.1.46.tgz"
      sha256 "5510b35bf1de4e44df86e72ba3ba805a1d5127298ab74ad93c6f3fc4fddeb29e"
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
