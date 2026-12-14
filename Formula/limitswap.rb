class Limitswap < Formula
  desc "Hand Claude Code work to another account before one hits its usage limit"
  homepage "https://github.com/voiji/limitswap"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.2/limitswap-aarch64-apple-darwin.tar.xz"
      sha256 "d2842ab7dcd1c31bc47beca45e55947906e4a8fa2d669127d084ed7989b7b819"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.2/limitswap-x86_64-apple-darwin.tar.xz"
      sha256 "d644b374a315ebd647639cc17a2d6aca3000e97b8b5a5455b4befdf75a1e6f4c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.2/limitswap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "236ef6ce25f06ac32d4edf2bcd1f591d9c926c81044008d5c0fe5204fbf2a59e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.2/limitswap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2cd8a36b9d9c005650509bec4fba2645c0fd9ce4c7eff2c39d2afafc6f2cdcd7"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "limitswap"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "limitswap"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "limitswap"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "limitswap"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
