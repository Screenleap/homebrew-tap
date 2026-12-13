class Screenleap < Formula
  desc "Hand an AI agent's browser or screen to a person, from any browser or phone"
  homepage "https://github.com/Screenleap/screenleap-agent"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.31/screenleap-darwin-arm64-0.1.31.tgz"
      sha256 "c3954b3ef5b6eca0d311d975a71e164a22719901d8922371e3e6fad9b73c5574"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.31/screenleap-darwin-x64-0.1.31.tgz"
      sha256 "2572cdcb08ec16755040cdbc5cb19cb6307869eaa46914b72288bd07d62a3a83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.31/screenleap-linux-arm64-0.1.31.tgz"
      sha256 "5efc75f07aa82a7252d094818f932f531f240572e354152ced54ce3378b56b75"
    end
    on_intel do
      url "https://github.com/Screenleap/screenleap-agent/releases/download/v0.1.31/screenleap-linux-x64-0.1.31.tgz"
      sha256 "ce86cf5d926ea82cc1d1ba015b53296267e7b49d22a8d6f09da469d35a2e4878"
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
