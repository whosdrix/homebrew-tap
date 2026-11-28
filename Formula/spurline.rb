class Spurline < Formula
  desc "Give every git worktree its own ports, databases and .env, so parallel coding agents stop colliding"
  homepage "https://github.com/whosdrix/spurline"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/whosdrix/spurline/releases/download/v0.1.0/spurline-aarch64-apple-darwin.tar.xz"
      sha256 "dc31188395f3d7c36badaf90851561f60ebdf321a5e4e92445f2545c1ffcdb9c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/whosdrix/spurline/releases/download/v0.1.0/spurline-x86_64-apple-darwin.tar.xz"
      sha256 "15423f9485f44874cd984fc0fce8d83d63e1b3f19db9566f10b96777d9b1ec4d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/whosdrix/spurline/releases/download/v0.1.0/spurline-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c0301adaf32fd25bb554adaa5e37820708aefc60255c43b198937af31f724c48"
    end
    if Hardware::CPU.intel?
      url "https://github.com/whosdrix/spurline/releases/download/v0.1.0/spurline-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ef7ade3610415733ffbe6c9d345c6ac941bda6e7676905bd6083b7e59932504c"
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
      bin.install "spurline"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "spurline"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "spurline"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "spurline"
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
