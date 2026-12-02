class Netprof < Formula
  desc "Sample per-interface network throughput on the connected Android device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/netprof-aarch64-apple-darwin.tar.xz"
      sha256 "45f364ce9b50a606dd6e8454a54e5f8cd28d4f0a8accb4b4eeb4c690222e9bdc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/netprof-x86_64-apple-darwin.tar.xz"
      sha256 "160032ad76a37238d6e10274f09c794a08a7a4964361847c8c6925c68b42d702"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/netprof-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f3d902c8963bd246ccc2832d2b395447142e07d60c9ceff5ee69909e6ef8369f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/netprof-x86_64-unknown-linux-musl.tar.xz"
      sha256 "acde5eb0d3e68cfca08a69c04d047b5c6d125b29bc760e93e9423b81bdba5d37"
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
      bin.install "netprof"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "netprof"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "netprof"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "netprof"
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
