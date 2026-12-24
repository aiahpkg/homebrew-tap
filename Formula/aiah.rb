class Aiah < Formula
  desc "Local on-device AI library for browser and Node, with the bench evaluation harness"
  homepage "https://github.com/aiahpkg/aiah"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.4.0/aiah-macos-arm64"
      sha256 "1ef63d49b77528f2c1256c48085ca3f6997a17398a392018d410854e3ccbe918"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.4.0/aiah-macos-x86_64"
      sha256 "f09836d25fec2698733ca87db784f562239c1d53b76431b05f73ebc2d9ea7497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.4.0/aiah-linux-arm64"
      sha256 "8c16af57682001c94592dfe319c4b9e9b020ea9003eec5462969b8677a23c186"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.4.0/aiah-linux-x86_64"
      sha256 "74ed85984fee12fc40abc86f646116896bd3d695d7cf4b708c0e57d2627a7679"
    end
  end

  def install
    bin.install Dir["aiah-*"].first => "aiah"
  end

  test do
    assert_match "", shell_output("#{bin}/aiah --help")
  end
end
