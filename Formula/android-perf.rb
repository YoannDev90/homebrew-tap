class AndroidPerf < Formula
  desc "App performance over adb — perf samples live CPU/RAM/battery/FPS and benchmarks cold/warm starts"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/android-perf-aarch64-apple-darwin.tar.xz"
      sha256 "57763e04ec1c17ca088f7fa2d0e57fa4fac9a56b6ef7c06ae9fe848af60fb71f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/android-perf-x86_64-apple-darwin.tar.xz"
      sha256 "1381139fc5f1787a06c6d111259934602c4040e35e274345d84ef33cdb7b4da8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/android-perf-aarch64-unknown-linux-musl.tar.xz"
      sha256 "96d0088bc70e4ae2940cea6cc728c8e16d7a170573ee789d6375edfe7a6026dc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/android-perf-x86_64-unknown-linux-musl.tar.xz"
      sha256 "93832df04d6f448ee2924bc5dd79d742b3738866e5b3d14696198dde8fde8806"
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
