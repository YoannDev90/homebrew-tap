class Trace < Formula
  desc "Capture an Android atrace/perfetto trace from the connected device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/trace-aarch64-apple-darwin.tar.xz"
      sha256 "c2e74652ced4e6636a845af534e8ac680ddb873ae5c8f4995add54ea4d43291d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/trace-x86_64-apple-darwin.tar.xz"
      sha256 "7f5539313d8bc865ab1e5bb6945b46ebe01128d49eac5173ac2db0211052c0dd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/trace-aarch64-unknown-linux-musl.tar.xz"
      sha256 "c39ac8b2223dadaf4ca5eb1166335052c4793292b69a2cfe170845b9ef86f883"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/trace-x86_64-unknown-linux-musl.tar.xz"
      sha256 "60dca10d719860adc8f3728b9a42aba61bf258176bd2134a87ea3f6310c7e3d2"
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
      bin.install "trace"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "trace"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "trace"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "trace"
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
