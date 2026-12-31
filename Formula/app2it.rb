# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.4.1/app2it-darwin-arm64"
      sha256 "2794c2470606c22decd70270170c1723e75d0fd04d180ed0b30a480403996907"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.4.1/app2it-darwin-amd64"
      sha256 "b6720cd80b403d9296014c464a732a683213e45f84be5918ec3c923395b2d421"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.4.1/app2it-linux-arm64"
      sha256 "a176a934e70a9cd1d66aecb2c72cfaa8b23fa91d47f9145204df795d2afeab86"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.4.1/app2it-linux-amd64"
      sha256 "72144bb8d1f466bc82996273ae655bee68075cc6e92881cfe20caf0e567dbe10"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
