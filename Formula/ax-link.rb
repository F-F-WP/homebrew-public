class AxLink < Formula
  desc "Connect AX Link models to supported AI provider runtimes"
  homepage "https://github.com/F-F-WP/homebrew-public"
  version "1.5.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/F-F-WP/homebrew-public/releases/download/ax-link-v1.5.2/ax-link_1.5.2_darwin_arm64.tar.gz"
      sha256 "434b18f266c9bfce15b88f07e63eab26c932310a03a60afd5b35ed2089ea89a1"
    else
      url "https://github.com/F-F-WP/homebrew-public/releases/download/ax-link-v1.5.2/ax-link_1.5.2_darwin_amd64.tar.gz"
      sha256 "f3bf2b1d981ecfbbcca32be8333069e0ac6faba3c50a1b8e8bbdcb263ced9b00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/F-F-WP/homebrew-public/releases/download/ax-link-v1.5.2/ax-link_1.5.2_linux_arm64.tar.gz"
      sha256 "40f1bfd60ea3f89ec8c18617f169e9b80acacd080b1eb02edd5d9e22cd9452a3"
    else
      url "https://github.com/F-F-WP/homebrew-public/releases/download/ax-link-v1.5.2/ax-link_1.5.2_linux_amd64.tar.gz"
      sha256 "f2d1865b9c34fd31c62539511c4d8700c85fa7aaae0877097f45d210335d2064"
    end
  end

  def install
    bin.install "ax-link"
  end

  test do
    assert_match "ax-link #{version}", shell_output("#{bin}/ax-link version")
    assert_match "ax-link setup orca", shell_output("#{bin}/ax-link help")
  end
end
