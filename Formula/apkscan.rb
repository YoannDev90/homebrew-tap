class Apkscan < Formula
  desc "Static APK audit — manifest, permissions, components and size without a device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkscan-aarch64-apple-darwin.tar.xz"
      sha256 "ab9e778980daf1ec99db3d04ecf903042e7b0f2f5bbff103cda9b79f05cb112d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkscan-x86_64-apple-darwin.tar.xz"
      sha256 "290c5931cbf530e707c8ac5c6862713b4045c7d0a9fc880bc9aaa1af6aa9f648"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkscan-aarch64-unknown-linux-musl.tar.xz"
      sha256 "603e095f668a266811f9a0268897e7d667759db4832c6d58c7a4e3e6454f885f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkscan-x86_64-unknown-linux-musl.tar.xz"
      sha256 "44b2bc2261ecea3479bb1727f333ea693d0fc8831c377134ef06c71f0c67947e"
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
