#!/usr/bin/env bash
# Switch Formula/harnbay.rb to a public HTTPS release tarball + sha256
# once https://github.com/yuri-karpovich/harnbay is made public.
# Usage: ./scripts/use-public-tarball.sh v0.1.0
set -euo pipefail

TAG="${1:-v0.1.0}"
TARBALL_URL="https://github.com/yuri-karpovich/harnbay/archive/refs/tags/${TAG}.tar.gz"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FORMULA_PATH="${SCRIPT_DIR}/../Formula/harnbay.rb"

TMP_TAR="$(mktemp)"
trap 'rm -f "$TMP_TAR"' EXIT

echo "Fetching ${TARBALL_URL} ..."
curl -fsSL "$TARBALL_URL" -o "$TMP_TAR"
SHA256="$(shasum -a 256 "$TMP_TAR" | awk '{print $1}')"

cat > "$FORMULA_PATH" <<EOF
class Harnbay < Formula
  desc "Per-directory MCP, plugin, skill, and rule manager for AI coding agents"
  homepage "https://github.com/yuri-karpovich/harnbay"
  url "${TARBALL_URL}"
  sha256 "${SHA256}"
  head "https://github.com/yuri-karpovich/harnbay.git", branch: "master"
  license "MIT"

  depends_on "python3"

  def install
    libexec.install "bin", "harnbay"
    (bin/"hb").write_env_script libexec/"bin/hb", PATH: "#{Formula["python3"].opt_bin}:\$PATH"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hb --version")
  end
end
EOF

echo "Updated ${FORMULA_PATH} with sha256=${SHA256}"
