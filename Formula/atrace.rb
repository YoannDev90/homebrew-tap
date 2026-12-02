class Atrace < Formula
  desc "Capture an Android atrace/perfetto trace from the connected device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/atrace-aarch64-apple-darwin.tar.xz"
      sha256 "4239e6e31834eaf17b8ff479611c411f9f87e419014c300505d9263d99c40c52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/atrace-x86_64-apple-darwin.tar.xz"
      sha256 "1a188af5db5c7e36dd22d574cfc8f7ecae5e567865c7ef4ba746804aa44a3fe4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/atrace-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b3060f7896d95eca49b491f701417005449b11a6b538fe7c29870c229a2e5ef9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/atrace-x86_64-unknown-linux-musl.tar.xz"
      sha256 "61a3fce064496d02d26a7e94e44f1e41914dfcef42a10ab714b30c5c2b803392"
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
