class RetuneForAll < Formula
  desc "A performance-oriented microtonal MIDI retuner that can send multi-timbral or MPE midi, supports scala scl/kbm file import, and reads & writes YAML presets."
  homepage "https://github.com/johnmichaelplatter/retune-for-all"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.2/retune-for-all-aarch64-apple-darwin.tar.xz"
      sha256 "7d688a9675e47f55b096fe4afa440573af4d8b6b128b2a522c221696d38231bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.2/retune-for-all-x86_64-apple-darwin.tar.xz"
      sha256 "15f0170454acf84dc37d785f6fa878ccf666afaca72d4d771a71593ff86795a6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.2/retune-for-all-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0de3f62636aa28542444c6b327c514d7db572a3fdfcb58dbde1e2246951661f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.2/retune-for-all-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8aa056b70898830324ce071acb48e9d0122538ac43557f0d53e577fa850ff00b"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "retune-for-all"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "retune-for-all"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "retune-for-all"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "retune-for-all"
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
