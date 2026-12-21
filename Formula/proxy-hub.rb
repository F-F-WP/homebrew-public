class ProxyHub < Formula
  desc "Manage Zero-Trust SaaS API proxy SSO sessions and access keys"
  homepage "https://github.com/F-F-WP/homebrew-public"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.2.0/proxy-hub_0.2.0_darwin_arm64.tar.gz"
      sha256 "012fb2d72af6fca5c2de27a3ff2bef95f5fdeb2a14826b9258d0f37162f0e6e9"
    else
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.2.0/proxy-hub_0.2.0_darwin_amd64.tar.gz"
      sha256 "b655401990b3a98e3fa2501995832068563fdccd0d4f4630b058fe98bf16a310"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.2.0/proxy-hub_0.2.0_linux_arm64.tar.gz"
      sha256 "aa806c5193b1b991ecc1b815114516e0f67e30be48904e880de34abe4d0ce4ec"
    else
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.2.0/proxy-hub_0.2.0_linux_amd64.tar.gz"
      sha256 "ebbfca901566ca22f55f077128c6b7d9e27597381b11091d556ecda41f674d74"
    end
  end

  def install
    bin.install "proxy-hub"
  end

  test do
    assert_match "proxy-hub #{version}", shell_output("#{bin}/proxy-hub version")
    assert_match "proxy-hub setup", shell_output("#{bin}/proxy-hub help")
  end
end
