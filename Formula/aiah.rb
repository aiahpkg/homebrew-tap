class Aiah < Formula
  desc "Local on-device AI library for browser and Node, with the bench evaluation harness"
  homepage "https://github.com/aiahpkg/aiah"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.5.0/aiah-macos-arm64"
      sha256 "6884e786d1449f99afc4dd55de39407a6d9004f183aefcb882a814f25e3168df"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.5.0/aiah-macos-x86_64"
      sha256 "f892e26f742f8cef698a60872a5bba31873c67cff28bbce903da8c65ab7a36e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.5.0/aiah-linux-arm64"
      sha256 "59e2bbccafc1f69385b56bb515c97b537f766bf291ee9c37b2d7dd12122ceaed"
    end
    on_intel do
      url "https://github.com/aiahpkg/aiah/releases/download/v0.5.0/aiah-linux-x86_64"
      sha256 "5fb817d52ca00bb081d43b0078da9ec93102c9fd4208ca856856ff42ad3c0451"
    end
  end

  def install
    bin.install Dir["aiah-*"].first => "aiah"
  end

  test do
    assert_match "", shell_output("#{bin}/aiah --help")
  end
end
