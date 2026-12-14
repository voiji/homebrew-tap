class Limitswap < Formula
  desc "Hand Claude Code work to another account before one hits its usage limit"
  homepage "https://github.com/voiji/limitswap"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.1/limitswap-aarch64-apple-darwin.tar.xz"
      sha256 "bd2e8be7fcd313ecb5766650bc8ec3f1ec1adc3b7322602706cc30941352adf0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.1/limitswap-x86_64-apple-darwin.tar.xz"
      sha256 "e6269ec67ec80f34ea35ebd175a9b771689f9936e68c3ba460b91b41dfd1768b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.1/limitswap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f77a4c71e3a565911e5ade3a60d0210d0bbcb0bb7284259f2c41d25b3488bd24"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voiji/limitswap/releases/download/v0.4.1/limitswap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "73cc2b41c0ff01eb4fb654234122a96c01e5b2c66f85a223dc80ef1d6ea27b0e"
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
