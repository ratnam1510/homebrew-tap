class Kiln < Formula
  desc "Every coding agent you're signed in to, in one terminal"
  homepage "https://github.com/ratnam1510/kiln"
  version "0.1.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.8/kiln-aarch64-apple-darwin.tar.xz"
      sha256 "5dade953cd853a65bc7983f5ff528ece9da7e24e8807c1698dd9325ebd5b2c88"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.8/kiln-x86_64-apple-darwin.tar.xz"
      sha256 "8b9e3cfafdf0c4ebe1229d5b975b626cedd9fe8e0b9c5b45f23d878f848b1616"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.8/kiln-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "49cea8f102375264cc00027f0576bc0b7c3d234b29710b2b9d9f1b2ba3a01202"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.8/kiln-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "607133549d7421a115f53cd625ebc68f2879a719ab37b96bd072ddb9bca15196"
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
