# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.5.0/app2it-darwin-arm64"
      sha256 "28943d20046478412bdece30663e93f85a907f66e610f94b58c14f6ce336ecfd"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.5.0/app2it-darwin-amd64"
      sha256 "2aedaf71493d9d8548d07328e7922b907d161f59ffe39744809ebea633b45b76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.5.0/app2it-linux-arm64"
      sha256 "db50b433f81c76bbee1c42f3bb9bc492797fec2c8d625af2c7621ba10560bb6b"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.5.0/app2it-linux-amd64"
      sha256 "55d2e6431115d4cbe0ed136c6466e2f90ba512445c70fcd00904e75413d85d62"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
