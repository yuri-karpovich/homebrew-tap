class Harnbay < Formula
  desc "Per-directory MCP, plugin, skill, and rule manager for AI coding agents"
  homepage "https://github.com/yuri-karpovich/harnbay"
  url "https://github.com/yuri-karpovich/harnbay/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "12c67127c5c655336b8ec37a3b8e53ccd9a6735ab5a6c649244fbfc7857a5f63"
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
