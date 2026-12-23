class Aiah < Formula
  desc "Local on-device AI library for browser and Node, with the bench evaluation harness"
  homepage "https://github.com/aiahpkg/aiah"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.3/aiah-macos-arm64"
      sha256 "cd8f06ea7d8fea40674ad4c4753508b3fdc9b439c7c849345581a7e0f242e616"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.3/aiah-macos-x86_64"
      sha256 "e92c57d643fbe6a65c16520fb65e574bf10f595ce69fed824e8d317c3cba84f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.3/aiah-linux-arm64"
      sha256 "b9952408d51080e0ed58cab2b06474575fa7a00ef90549f366ae57a65be4f8c3"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.3.3/aiah-linux-x86_64"
      sha256 "1def9cca9761c5a6772feae33907e84bf359ae62b291e58f025b7a6758f7060b"
    end
  end

  def install
    bin.install Dir["aiah-*"].first => "aiah"
  end

  test do
    assert_match "", shell_output("#{bin}/aiah --help")
  end
end
