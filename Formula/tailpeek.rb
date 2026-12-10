class Tailpeek < Formula
  desc "Private live link to your Mac's dev server over Tailscale"
  homepage "https://github.com/voiji/tailpeek"
  url "https://github.com/voiji/tailpeek/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "41ec80fd75eafc25b7e155ca0438b55bf1d2de053675a2054616cfe68371222b"
  license "MIT"

  depends_on "jq"
  depends_on :macos

  def install
    # The skill folder carries the script, so the command and the skill run the same file.
    pkgshare.install "skills"
    bin.install_symlink pkgshare/"skills/tailpeek/scripts/tailpeek"
  end

  def caveats
    <<~EOS
      To use the /tailpeek skill in Claude Code, link it:
        skills="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
        mkdir -p "$skills"
        ln -sfn "#{opt_pkgshare}/skills/tailpeek" "$skills/tailpeek"

      Then run `tailpeek doctor` to see what is left to set up.
    EOS
  end

  test do
    assert_match "private HTTPS link", shell_output("#{bin}/tailpeek --help")
    assert_match "--connect", shell_output("#{bin}/tailpeek --help")
    assert_match "brew upgrade tailpeek", shell_output("#{bin}/tailpeek update")
  end
end
