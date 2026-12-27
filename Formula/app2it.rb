# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.1.0/app2it-darwin-arm64"
      sha256 "f8fa2d377576474cfba1c2ac8c093b154518988386ea398014d6c0473cc75baf"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.1.0/app2it-darwin-amd64"
      sha256 "0bb45e3e85b6d1711ca081bafca924ee68c4feb61ea61ae9e54cfde60b017abb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.1.0/app2it-linux-arm64"
      sha256 "8b6456da119efa70667ef53bea656de10457355d46e58563d60df54d35bc2849"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.1.0/app2it-linux-amd64"
      sha256 "fdc2921dca347fe000c38da4f9d169472ad09e823e244938b592dc3377380cf0"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
