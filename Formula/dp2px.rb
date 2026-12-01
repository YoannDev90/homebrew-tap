class Dp2px < Formula
  desc "px ↔ dp ↔ sp converter — offline, or against the device's real density"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/dp2px-aarch64-apple-darwin.tar.xz"
      sha256 "70d865fd411dbaba01e9487ba3eedb1338ef3ae2d06309e875042d9c567bb581"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/dp2px-x86_64-apple-darwin.tar.xz"
      sha256 "440f9fb788e30fbffc09f6354f7d771ed107574433d2407595aa8a5799bde686"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/dp2px-aarch64-unknown-linux-musl.tar.xz"
      sha256 "1e1ff77449daac396ffeea734eec5324d8d6636fbcc8ef0df4990e27d510066d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/dp2px-x86_64-unknown-linux-musl.tar.xz"
      sha256 "555bbec8513dd185b9bcbf131df09879755b4efd4a348645d4cc95383a6e760e"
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
      bin.install "dp2px"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dp2px"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dp2px"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dp2px"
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
