class Fsome < Formula
  desc "Find and enrich B2B contacts and companies from the command-line"
  homepage "https://fsome.com/"
  url "https://registry.npmjs.org/@fsome/cli/-/cli-1.0.0.tgz"
  sha256 "382ff9bbee5847b6001eba69526fcf550f38c2eedfff6f527424b106d97105de"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fsome --version")
    assert_match "https://fsome.com/mcp", shell_output("#{bin}/fsome mcp config --client cursor")
  end
end
