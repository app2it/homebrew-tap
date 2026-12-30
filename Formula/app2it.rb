# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.3.0/app2it-darwin-arm64"
      sha256 "9a90a7e20bc6a32586994996cc65607fb7019fcd87bd8cb1f12a1cb9f2a0958d"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.3.0/app2it-darwin-amd64"
      sha256 "5d757b497e583daeb56745ad1952d9edfe1c066701d5643ca8e3ebae49ce3d4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.3.0/app2it-linux-arm64"
      sha256 "2b0252a7ebdf27f2b399bf23e456db7df0b7224e6ba2d194943c03ea0875420d"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.3.0/app2it-linux-amd64"
      sha256 "9fd1e7d402682e67824a7428040cf1fa8ffacbec5983654c643630b2a79d953b"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
