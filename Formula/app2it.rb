# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.2.0/app2it-darwin-arm64"
      sha256 "56a2379f8a7d28b2336aae66cb83200edd437ed8ab18900fc150e8d36eb31c46"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.2.0/app2it-darwin-amd64"
      sha256 "ea0300e1ccf7df9edd8da0a818434da91d59bb01b75faad137758ef8bfdd67d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/app2it/app2it/releases/download/v0.2.0/app2it-linux-arm64"
      sha256 "b9ed3afe2d6a3bbe2acdef6a6c1d4c51391e36f5c5f979e718f12820c685c13e"
    end
    on_intel do
      url "https://github.com/app2it/app2it/releases/download/v0.2.0/app2it-linux-amd64"
      sha256 "78707b463a75ba590cdfce03437e553f5878ad5ff0834a04bdf653cbab221de0"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
