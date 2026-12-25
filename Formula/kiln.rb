class Kiln < Formula
  desc "Every coding agent you're signed in to, in one terminal"
  homepage "https://github.com/ratnam1510/kiln"
  version "0.1.10"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.10/kiln-aarch64-apple-darwin.tar.xz"
      sha256 "2bf3301ec8f273961278ae76eac78798606fd39f65d21a6b97b20e293a368fbb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.10/kiln-x86_64-apple-darwin.tar.xz"
      sha256 "e0623ec3c9a3e220b8bfe473365376ccd694c4a2f4eb0f6125f422da871ccc8f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.10/kiln-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a4c1ffe3efae13378e7589e1ef22ce373babb6c2804fffa86cbefc70a4c310bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.10/kiln-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "26d972b8283f8fa31e63761e60f10045fda713789cfd0d5637ea491fff2a1c19"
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
