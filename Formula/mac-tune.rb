# Template for rodrigomcps/homebrew-tap Formula/mac-tune.rb.
# The release job replaces 2.0.0 and 016a976aca50b367155556b6d6a8cc5ce8f42c9e5ea5f071e13dc829295271f1 (sha256 of the v2.0.0 source tarball).
class MacTune < Formula
  desc "Read-only Mac forensics: what filled System Data and what drains your battery"
  homepage "https://github.com/rodrigomcps/mac-tune"
  url "https://github.com/rodrigomcps/mac-tune/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "016a976aca50b367155556b6d6a8cc5ce8f42c9e5ea5f071e13dc829295271f1"
  license "MIT"

  depends_on :macos

  uses_from_macos "python", since: :catalina

  def install
    libexec.install "bin", "scripts", "VERSION", "AGENTS.md", "SKILL.md"
    bin.install_symlink libexec/"bin/mac-tune"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mac-tune --version")
    system bin/"mac-tune", "doctor", "--json"
    system bin/"mac-tune", "compare", "--help"
  end
end
