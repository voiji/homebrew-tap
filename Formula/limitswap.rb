class Limitswap < Formula
  desc "Hand Claude Code work to another account before one hits its usage limit"
  homepage "https://github.com/voiji/limitswap"
  version "0.4.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.3/limitswap-aarch64-apple-darwin.tar.xz"
      sha256 "edfe8ee221df00a7f648bb4546f56605c66b20a37cac0d910c2f05110670dbe2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.3/limitswap-x86_64-apple-darwin.tar.xz"
      sha256 "b826e13cba6a4e03b8d0f1e7279969612d894676cf6318e6d248a05bc20298c1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.3/limitswap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c6a7d61e7c92fa7f91f1a0d80d16a3e2d15664b1942498b20d457117425e4f2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.3/limitswap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "495e2955a223f7f85f295b57ee10bc61b9149e7b75f755b8f0070f2d5a1932b0"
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
