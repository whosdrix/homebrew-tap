class Lockdot < Formula
  desc "Encrypted .env files you can commit to git and share with your team"
  homepage "https://github.com/whosdrix/lockdot"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/whosdrix/lockdot/releases/download/v0.1.0/lockdot-aarch64-apple-darwin.tar.xz"
      sha256 "0316f41bee995f30165023466ff224908a3c17867948b82284a1d47a35875f95"
    end
    if Hardware::CPU.intel?
      url "https://github.com/whosdrix/lockdot/releases/download/v0.1.0/lockdot-x86_64-apple-darwin.tar.xz"
      sha256 "f854d7f78a8c95fab24c998f36abf0b2ee43f5be83baccc7294a3b7d4276090c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/whosdrix/lockdot/releases/download/v0.1.0/lockdot-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2ebaf78498c477bde5592d981da6fe597059dae2c15c86c7315191639ceb0a0d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/whosdrix/lockdot/releases/download/v0.1.0/lockdot-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ad9b5d33a4a01e38c40fdc9e1830e4e923d03653c57ad57bef5bcabca553a2c6"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "lockdot"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lockdot"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lockdot"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lockdot"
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
