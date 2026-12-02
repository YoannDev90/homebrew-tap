class Uitool < Formula
  desc "Practical Android UI driver — dump, find, tap, shot over adb"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uitool-aarch64-apple-darwin.tar.xz"
      sha256 "6eee549304f6e007af555fb02237642847680621ce6f490d15081b73cac4b7d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uitool-x86_64-apple-darwin.tar.xz"
      sha256 "09442ce7988c4fee39ac07e79fecf2ed2d95002f90a10e2dc07c47c7882c971a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uitool-aarch64-unknown-linux-musl.tar.xz"
      sha256 "a5d78b62b1639f469d8b7b41b855672e7a836f7446f480703e650c6d61b54337"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uitool-x86_64-unknown-linux-musl.tar.xz"
      sha256 "9177514e602e78bd9335aafaae3ff1e4bb7d7aae30239ff2a83109a2fd920ce4"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "uitool"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "uitool"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "uitool"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "uitool"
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
