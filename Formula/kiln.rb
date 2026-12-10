class Kiln < Formula
  desc "Every coding agent you're signed in to, in one terminal"
  homepage "https://github.com/ratnam1510/kiln"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.4/kiln-aarch64-apple-darwin.tar.xz"
      sha256 "a7ed891b7c0421739d829fd72a3af4b7293cbce0ebd7c982009920c37e0c97a1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.4/kiln-x86_64-apple-darwin.tar.xz"
      sha256 "6e0e187eb5423d3c8fedee1bdf1010dc888d24dc867915ddf637f9a370aa32d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.4/kiln-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d5c44f436fcad57ca2aa5436ece98d978b4d5ea20a524fd260324358fff513c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.4/kiln-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "52ec16c5e6a7851431aa8f6ae22fe9cfb081d87a2ce54e4a082bd2bcaf400234"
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
