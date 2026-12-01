class Devstate < Formula
  desc "Snapshot a connected Android device — build, battery, memory, storage, screen and foreground app"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/devstate-aarch64-apple-darwin.tar.xz"
      sha256 "50bae8918175ecd0169099ca89dcf6936942118692c5603942f1eb9b9c4805a0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/devstate-x86_64-apple-darwin.tar.xz"
      sha256 "78211e31c052504c9beb88db96222027d5880ba3be7771dd6c01119efb9749d2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/devstate-aarch64-unknown-linux-musl.tar.xz"
      sha256 "19730adca09000110257543cf78eba93d0a0d2e9f8df4c085d6a77ce08c1619f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/devstate-x86_64-unknown-linux-musl.tar.xz"
      sha256 "a8fc623694a239e0bfd835b69eebd7e63e331e8d92ecb1c7654c3f56a1d477d2"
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
      bin.install "devstate"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "devstate"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "devstate"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "devstate"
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
