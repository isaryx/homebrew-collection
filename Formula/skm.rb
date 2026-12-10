class Skm < Formula
  desc "Manage AI agent skills from one local library"
  homepage "https://github.com/isaryx/skill-manager"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.2/skm-0.7.2-macos-arm64.tar.gz"
      sha256 "19e34628c79b3c91cf133f5511cf2fdefee8fc7ddfaece5902e8f4ff923297f4"
    end
    on_intel do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.2/skm-0.7.2-macos-x86_64.tar.gz"
      sha256 "dc520c4c72700ce1246224cbeed8dfdc77a84757b536d93a832451692482a96b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.2/skm-0.7.2-linux-arm64.tar.gz"
      sha256 "f427f13f4373f0142974100f49f590eb48ed08b80eb5b2a25468dd10a7e04f06"
    end
    on_intel do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.2/skm-0.7.2-linux-x86_64.tar.gz"
      sha256 "c37648d555a288dad3d98a56dfc072834772e983a237fcb8847d1e21bc7e0f64"
    end
  end

  def install
    bin.install "skm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skm --version")
  end
end
