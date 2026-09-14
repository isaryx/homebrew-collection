class Skm < Formula
  desc "Manage AI agent skills from one local library"
  homepage "https://github.com/isaryx/skill-manager"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.1/skm-0.7.1-macos-arm64.tar.gz"
      sha256 "930ae7673f02390a475a281ab1238716a879225d7c20fcfab462c11a46ed50f1"
    end
    on_intel do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.1/skm-0.7.1-macos-x86_64.tar.gz"
      sha256 "2c396d16c14a93aa28f0c76ab9a9885a3de7a421524e05a187b40510c4fb3694"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.1/skm-0.7.1-linux-arm64.tar.gz"
      sha256 "c1ed48db737a2671233dc577e963f2916b7f8d0ba72a898927e425d84df2b32c"
    end
    on_intel do
      url "https://github.com/isaryx/skill-manager/releases/download/v0.7.1/skm-0.7.1-linux-x86_64.tar.gz"
      sha256 "fd9403224feb289acd8e494018be5caf0a58692b1d9675ab4ed94dc70210d7af"
    end
  end

  def install
    bin.install "skm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skm --version")
  end
end
