class Layoutlint < Formula
  desc "UI hierarchy lint — touch targets, overlap, labels, from a uiautomator dump"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/layoutlint-aarch64-apple-darwin.tar.xz"
      sha256 "bb58f4a5806f129df98671accce1aaede89cb883a0eb26eb307feb5962a3c65b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/layoutlint-x86_64-apple-darwin.tar.xz"
      sha256 "bb59c5ea5038cdea1a37fc2136f267f6581abe06b58435206111b02e89a973df"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/layoutlint-aarch64-unknown-linux-musl.tar.xz"
      sha256 "9f50c29d83cdb40ef68327e8f18c2d7185e315377494135b2aadc2468981d0bf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/layoutlint-x86_64-unknown-linux-musl.tar.xz"
      sha256 "38f4d707b16de2f02bb77728a98a2a05e7d5216255aa878aad94e8d5542abc31"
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
      bin.install "layoutlint"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "layoutlint"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "layoutlint"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "layoutlint"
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
