class Apkscan < Formula
  desc "Static APK audit — manifest, permissions, components and size without a device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkscan-aarch64-apple-darwin.tar.xz"
      sha256 "b475bdc91e07e3bfe157231cc7b5ef8232be0131a13cbf01e418dce460a19e4a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkscan-x86_64-apple-darwin.tar.xz"
      sha256 "b2964237c4c038f000611838d5805115a3a0e9aba723e09c9e6c24e692ac3bc7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkscan-aarch64-unknown-linux-musl.tar.xz"
      sha256 "928b36d4d93c7fa695f63608bdad89d58310a4ce6ac139860c5119b34d4c196d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkscan-x86_64-unknown-linux-musl.tar.xz"
      sha256 "05bdf5fd1b09e555ea98193cf575d8b34412fbd355a06af4a1395ed96336605f"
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
      bin.install "apkscan"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "apkscan"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "apkscan"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "apkscan"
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
