class Limitswap < Formula
  desc "Hand Claude Code work to another account before one hits its usage limit"
  homepage "https://github.com/voiji/limitswap"
  version "0.4.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.4/limitswap-aarch64-apple-darwin.tar.xz"
      sha256 "8b757d6c07ed7655167980ce338ad198efde20db2aacddedbfade772f14b0f48"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.4/limitswap-x86_64-apple-darwin.tar.xz"
      sha256 "1630350fe49204171b812ea185f2e4b59fddc9091342ef9074b47d92a9b072eb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.4/limitswap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0622b31df805b5af8944b1d93e73fdf34d1919fdb0390b1337fb114c45cfbab3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.4/limitswap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dedd8b1f7604a59f79b1cafc7177503c92d5c50b5c435146a34b0615cc6e8f5c"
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
