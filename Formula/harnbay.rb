class Harnbay < Formula
  desc "Per-directory MCP, plugin, skill, and rule manager for AI coding agents"
  homepage "https://github.com/yuri-karpovich/harnbay"
  url "https://github.com/yuri-karpovich/harnbay/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "1fffa5c906ea029c4a7ccdbe083dd54e20e16d9efa0d4dd12b6ce6a211ef27f8"
  head "https://github.com/yuri-karpovich/harnbay.git", branch: "main"
  license "MIT"

  depends_on "python3"

  def install
    libexec.install "bin", "harnbay"
    (bin/"hb").write_env_script libexec/"bin/hb", PATH: "#{Formula["python3"].opt_bin}:$PATH"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hb --version")
  end
end
