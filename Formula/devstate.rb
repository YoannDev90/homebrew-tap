class Devstate < Formula
  desc "Snapshot a connected Android device — build, battery, memory, storage, screen and foreground app"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/devstate-aarch64-apple-darwin.tar.xz"
      sha256 "e23f6af263c579697f1bc10e42760efbddd42274c65c5e58aad7eb5811bc18e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/devstate-x86_64-apple-darwin.tar.xz"
      sha256 "9cdcebeae568e97102d3d0a7cba8766cdad50e3da3026eb569b5f9900d1c3652"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/devstate-aarch64-unknown-linux-musl.tar.xz"
      sha256 "0b0ef60912b3c1340ce99af0c8369b805ef50ef6ba855b67d60eb9353805308b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/devstate-x86_64-unknown-linux-musl.tar.xz"
      sha256 "0e07dfe245522b62f5c7319c11f47a12ba1d7ad813b153fea4930629a43b8ab0"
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
