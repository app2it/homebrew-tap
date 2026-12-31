# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.4.0/app2it-darwin-arm64"
      sha256 "56cd3bed714048d2db46ebb64ca780e49ae87ac25faaaa2d10c72cc1a091b884"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.4.0/app2it-darwin-amd64"
      sha256 "b783dd9d2aab906f5ca086a95f72ae6e48702abc45b989bf265b24a9b8081e78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.4.0/app2it-linux-arm64"
      sha256 "22d0967bf82cb544d79de4e96c449d893fe4d16709cbb32299066feb0613bf22"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.4.0/app2it-linux-amd64"
      sha256 "812bd800c68508a1cc1a5db8fe97f944a7671b85ed0e97102440ba6fae4ef639"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
