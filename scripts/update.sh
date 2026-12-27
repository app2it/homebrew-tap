#!/bin/sh
# Write Formula/app2it.rb for a release, the latest by default:
#
#   scripts/update.sh [vX.Y.Z]
#
# The checksums come from the release's SHA256SUMS, after cosign confirms that
# app2it's own release workflow signed them.
set -eu
cd "$(dirname "$0")/.."
releases=https://github.com/app2it/app2it/releases
version=${1:-}
if [ -z "$version" ]; then
  latest=$(curl -fsSL -o /dev/null -w '%{url_effective}' "$releases/latest")
  version=${latest##*/}
fi
echo "$version" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$' || { echo "not a release version: $version" >&2; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for f in SHA256SUMS SHA256SUMS.sigstore.json; do
  curl -fsSL -o "$tmp/$f" "$releases/download/$version/$f"
done
cosign verify-blob --new-bundle-format --bundle "$tmp/SHA256SUMS.sigstore.json" \
  --certificate-identity "https://github.com/app2it/app2it/.github/workflows/release.yml@refs/tags/$version" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com "$tmp/SHA256SUMS"
sha() {
  s=$(awk -v f="app2it-$1" '$2 == f { print $1 }' "$tmp/SHA256SUMS")
  echo "$s" | grep -Eq '^[0-9a-f]{64}$' || { echo "no checksum for $1" >&2; exit 1; }
  echo "$s"
}
da=$(sha darwin-arm64); dx=$(sha darwin-amd64); la=$(sha linux-arm64); lx=$(sha linux-amd64)
base="$releases/download/$version"

cat >Formula/app2it.rb <<RUBY
# Written by scripts/update.sh. Don't edit by hand.
class App2it < Formula
  desc "Deploy internal tools to your organization's app2it platform"
  homepage "https://app2it.com"
  version "${version#v}"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "$base/app2it-darwin-arm64"
      sha256 "$da"
    end
    on_intel do
      url "$base/app2it-darwin-amd64"
      sha256 "$dx"
    end
  end

  on_linux do
    on_arm do
      url "$base/app2it-linux-arm64"
      sha256 "$la"
    end
    on_intel do
      url "$base/app2it-linux-amd64"
      sha256 "$lx"
    end
  end

  def install
    bin.install Dir["app2it-*"].first => "app2it"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/app2it version")
  end
end
RUBY
echo "Formula/app2it.rb is at $version"
