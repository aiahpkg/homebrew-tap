class Aiah < Formula
  desc "Local on-device AI library for browser and Node, with the bench evaluation harness"
  homepage "https://github.com/aiahpkg/aiah"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.1/aiah-macos-arm64"
      sha256 "25adfcbcdc8239f92a6232ccdd8c9df4591baafda6eac530165202c91efa5ef1"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.1/aiah-macos-x86_64"
      sha256 "8abe4f93f017dbba4a74eb66272ac1ec72f1dc0ecb4b482d31d12d15e0eb008d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.1/aiah-linux-arm64"
      sha256 "40ebd62fa95a1c3f25408fe8be4fd20913b7b346cec1d007249f75c126d697c8"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.1/aiah-linux-x86_64"
      sha256 "82307f4c0daa678e86550f0dfdeb5842e662fa4fb90099be28b7af42854b85fc"
    end
  end

  def install
    bin.install Dir["aiah-*"].first => "aiah"
  end

  test do
    assert_match "", shell_output("#{bin}/aiah --help")
  end
end
