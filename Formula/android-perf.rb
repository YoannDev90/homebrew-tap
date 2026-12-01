class AndroidPerf < Formula
  desc "App performance over adb — perf samples live CPU/RAM/battery/FPS and benchmarks cold/warm starts"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/android-perf-aarch64-apple-darwin.tar.xz"
      sha256 "01102fd001315039e7eaa652aad65e16014eace0c99a9df47495cf3473be44e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/android-perf-x86_64-apple-darwin.tar.xz"
      sha256 "44012779275b084d28ca7089be903e296638fb661761cf71495608014882ecaf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/android-perf-aarch64-unknown-linux-musl.tar.xz"
      sha256 "dc47f883f0ecfc78d0af95ad9d79e6e8b96bda3607ff5dc52bf6f2f6609b570b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/android-perf-x86_64-unknown-linux-musl.tar.xz"
      sha256 "3f55b2b11fccb629382145716a412c86d1593b8e1c163cdc06716d6fb05add98"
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
      bin.install "perf"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "perf"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "perf"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "perf"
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
