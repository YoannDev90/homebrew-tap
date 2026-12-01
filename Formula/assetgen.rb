class Assetgen < Formula
  desc "Android density asset generator — launcher, notification, adaptive, 9-patch, debug badges from one source PNG"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/assetgen-aarch64-apple-darwin.tar.xz"
      sha256 "8cc4929abf5c706afa9d45fdfde431341a82043be9b2f9e7e605fbb9ffc946e0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/assetgen-x86_64-apple-darwin.tar.xz"
      sha256 "3eee4d9ef2be96ea731024a550c2b96a60d7055d8a092adac3ab8a665021a771"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/assetgen-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b61a11b7f9971c5829fdba787c58684f2bf07848a6b6948735c574982917b8b6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/assetgen-x86_64-unknown-linux-musl.tar.xz"
      sha256 "17d441aad8cce8f6c6b4ad36ea142f051911e0ed3b532af75f115d7316f41ce6"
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
