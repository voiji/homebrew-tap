class Limitswap < Formula
  desc "Hand Claude Code work to another account before one hits its usage limit"
  homepage "https://github.com/wporoslo/limitswap"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wporoslo/limitswap/releases/download/v0.3.0/limitswap-aarch64-apple-darwin.tar.xz"
      sha256 "6580d44974c90fd9d9e01bcf59c51e67ebb5dd2548c7465267f6f7fb329c58f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wporoslo/limitswap/releases/download/v0.3.0/limitswap-x86_64-apple-darwin.tar.xz"
      sha256 "dd93e0c4bd33562c0a1417d6b4761677f2fcb3914a2941e7acd51919ef411824"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wporoslo/limitswap/releases/download/v0.3.0/limitswap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bd7600434d6a8f4124c716ec82a9391a1a65993afd3280d6acd99e72a012f6d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wporoslo/limitswap/releases/download/v0.3.0/limitswap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "259ae15fa107770523c474a2dc0079126f64c458ddea7076a0587be27466dc1d"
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
