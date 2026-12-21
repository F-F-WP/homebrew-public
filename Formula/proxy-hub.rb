class ProxyHub < Formula
  desc "Manage Zero-Trust SaaS API proxy SSO sessions and access keys"
  homepage "https://github.com/F-F-WP/homebrew-public"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.1.0/proxy-hub_0.1.0_darwin_arm64.tar.gz"
      sha256 "3a0bbd7c61ed996f0bd4deb2d3f5e4d876064adddfceec49a75f99496ad40032"
    else
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.1.0/proxy-hub_0.1.0_darwin_amd64.tar.gz"
      sha256 "7fb7f03d70f90e0cf2fb037f4379a628e933b58d1cb5a16c1edd0eda5884ba06"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.1.0/proxy-hub_0.1.0_linux_arm64.tar.gz"
      sha256 "32ceec089aee29dca06673b9727b44a6de80e98a5d7d9962ed615df83ef25b92"
    else
      url "https://github.com/F-F-WP/homebrew-public/releases/download/proxy-hub-v0.1.0/proxy-hub_0.1.0_linux_amd64.tar.gz"
      sha256 "f1a15e981d4908cb84305680979a9b353794706835b986bcbdbafb8752c60d20"
    end
  end

  def install
    bin.install "proxy-hub"
  end

  test do
    assert_match "proxy-hub #{version}", shell_output("#{bin}/proxy-hub version")
    assert_match "proxy-hub key request", shell_output("#{bin}/proxy-hub help")
  end
end
