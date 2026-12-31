class RetuneForAll < Formula
  desc "A performance-oriented microtonal MIDI retuner that can send multi-timbral or MPE midi, supports scala scl/kbm file import, and reads & writes YAML presets."
  homepage "https://github.com/johnmichaelplatter/retune-for-all"
  version "0.2.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.4/retune-for-all-aarch64-apple-darwin.tar.xz"
      sha256 "5b30cc01074aadd359bf698e3d3ddf9be043b20d1cd190b14dd76a3f7db45735"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.4/retune-for-all-x86_64-apple-darwin.tar.xz"
      sha256 "c4bd2002084e5ffd83ad67ed05453f4c3eb7cc7d42fe6e9556cad8802aef13b2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.4/retune-for-all-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "df2398d50b5615dc56590c8ae2e0aa0f91d22dd37283359ce1ad42b649162a4b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnmichaelplatter/retune-for-all/releases/download/v0.2.4/retune-for-all-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b90be6f1ef26cf3529c2cbd5e8d22b604256800606b892a7e136e5f4a9a54b65"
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
