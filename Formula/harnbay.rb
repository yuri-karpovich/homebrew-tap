class Harnbay < Formula
  desc "Per-directory MCP, plugin, skill, and rule manager for AI coding agents"
  homepage "https://github.com/yuri-karpovich/harnbay"
  url "https://github.com/yuri-karpovich/harnbay/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "5b62996d503983a531efa5bb443db09ec2e57e89089a5b706e5f6ece52f93908"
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
