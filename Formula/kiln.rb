class Kiln < Formula
  desc "Every coding agent you're signed in to, in one terminal"
  homepage "https://github.com/ratnam1510/kiln"
  version "0.1.14"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.14/kiln-aarch64-apple-darwin.tar.xz"
      sha256 "2687cc4a72fa88cada51b5d1a2f09a0cd9674ef59d8c34d360b91cc3adbaa518"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.14/kiln-x86_64-apple-darwin.tar.xz"
      sha256 "0a742f50fc5a6d4620660c09bdb70f8c71e118fb1cd5504362d3c001315e5969"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.14/kiln-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "19b1d951ec8db8281d4f3b0b8d0ad09814d22a28941424ae7df831e6c5f78b3d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ratnam1510/kiln/releases/download/v0.1.14/kiln-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4a2df052875611f6f384b54b7e3f34e97dcd564015e0346ee3d535e5087a6ab2"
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
