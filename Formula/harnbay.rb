class Harnbay < Formula
  desc "Per-directory MCP, plugin, skill, and rule manager for AI coding agents"
  homepage "https://github.com/yuri-karpovich/harnbay"
  url "https://github.com/yuri-karpovich/harnbay/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "b2f0b9bcece146f009d3899436d4c674422002bcd010630adf46e8895ae54a17"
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
