class Assetgen < Formula
  desc "Android density asset generator — launcher, notification, adaptive, 9-patch, debug badges from one source PNG"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/assetgen-aarch64-apple-darwin.tar.xz"
      sha256 "6d7b408af29fd0ee2c77adf9ed8b1362724d3f44882cce2200a9ee8e6245cd47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/assetgen-x86_64-apple-darwin.tar.xz"
      sha256 "0d5b83d678c1abae066c53dfcd494af495fdb245ec820aca88a4ea298a1bef3e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/assetgen-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b4234fa5cc32dc7dd41ee289e9672bc24fcb852f09ab04828c2b4f56e4e79381"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/assetgen-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d021a00444574d3b15a8aaa506861dee814b9a8a99e4311d0c15116ada8fdabb"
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
      bin.install "assetgen"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "assetgen"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "assetgen"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "assetgen"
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
