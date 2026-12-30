# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.3.1/app2it-darwin-arm64"
      sha256 "5f6098124196859abeea94a0a86df53096e8fe0a2001d12d43c1e9ecf04515a5"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.3.1/app2it-darwin-amd64"
      sha256 "73ef9b88eb1103cd6ab41e69bab1f865aedfe5dfae9b88dd227031ee2b4d7652"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.3.1/app2it-linux-arm64"
      sha256 "9a4c66854495727be81af9d8c9f7da876b31dbc179e13f972f9024a0e2253306"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.3.1/app2it-linux-amd64"
      sha256 "5770a93f4256a8258d7bb03a97cfe04ee6c1108a105e7a221e0478504815b137"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
