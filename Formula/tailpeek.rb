class Tailpeek < Formula
  desc "Private live link to your Mac's dev server over Tailscale"
  homepage "https://github.com/voiji/tailpeek"
  url "https://github.com/voiji/tailpeek/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0f9724562da22a7f9296b8014f4c1aa0a4f4d2bb960d9c92f8657e989426330c"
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
        mkdir -p ~/.claude/skills
        ln -sfn "#{opt_pkgshare}/skills/tailpeek" ~/.claude/skills/tailpeek

      Then run `tailpeek doctor` to see what is left to set up.
    EOS
  end

  test do
    assert_match "private HTTPS link", shell_output("#{bin}/tailpeek --help")
    assert_match "brew upgrade tailpeek", shell_output("#{bin}/tailpeek update")
  end
end
