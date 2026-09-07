class Skm < Formula
  desc "Manage AI agent skills from one local library"
  homepage "https://github.com/isaryx/skill-manager"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.5.1/skm-0.5.1-macos-arm64.tar.gz"
      sha256 "80055cadab4bf90c797c80fd5c89339c37eb739d3303dd57bffb6af9512f4acf"
    end
    on_intel do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.5.1/skm-0.5.1-macos-x86_64.tar.gz"
      sha256 "886d45331c5c2082f545ff360a35453234fbc2c40506ab5f2818505db5f727c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.5.1/skm-0.5.1-linux-arm64.tar.gz"
      sha256 "407dad286cf9688f64a3e9f39380108f3c936f10ec0b3fe6affcdb72716bb765"
    end
    on_intel do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.5.1/skm-0.5.1-linux-x86_64.tar.gz"
      sha256 "9c2014b1b86b908072aabf09e60edc824e50ceb11d72b24455531eceb3e4f827"
    end
  end

  def install
    bin.install "skm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skm --version")
  end
end
