class Limitswap < Formula
  desc "Hand Claude Code work to another account before one hits its usage limit"
  homepage "https://github.com/voiji/limitswap"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.3.1/limitswap-aarch64-apple-darwin.tar.xz"
      sha256 "61d03a7c2b7ad80876dcb09dc39e27cf47a15e9ebd9d19808b4a07aab7c02e2d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.3.1/limitswap-x86_64-apple-darwin.tar.xz"
      sha256 "534b773920d2a9a529b28dc1af5294507a0edf0fc395ce4d018c9346a14f58e3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.3.1/limitswap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "06c01c16895d156c1edc14809230051bdaee78a3809dacd6999cc29909ab4d62"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.3.1/limitswap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9a5241f84c051583ad0173eda3f1f9b2a2f793943248839c58a98ebfb194b615"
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
