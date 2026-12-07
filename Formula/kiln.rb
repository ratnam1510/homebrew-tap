class Kiln < Formula
  desc "Every coding agent you're signed in to, in one terminal"
  homepage "https://github.com/ratnam1510/kiln"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.0/kiln-aarch64-apple-darwin.tar.xz"
      sha256 "79d0d3a08228050d6e7ace1a5860de5ce5c39a021c95f853b1254c3571c9fb9a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.0/kiln-x86_64-apple-darwin.tar.xz"
      sha256 "cbf868951c8b6ac42ae7973efaeb7c3863d0231e2b67f56bdb198b967da7b465"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.0/kiln-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bd9ee9028a80b2419067e573cd03674890c405a7c144b7c4cbf1a52c220ff8d4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.0/kiln-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9fc058c73c6301206faaea9cc02736b932da9dfc1c48ecda219b6e426aa891c5"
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
      bin.install "kiln"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "kiln"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "kiln"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "kiln"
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
