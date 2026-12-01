class Layoutlint < Formula
  desc "UI hierarchy lint — touch targets, overlap, labels, from a uiautomator dump"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/layoutlint-aarch64-apple-darwin.tar.xz"
      sha256 "a0b9801241e2096774663677450e6f53c0f3445e14294f175ba265ddac907abb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/layoutlint-x86_64-apple-darwin.tar.xz"
      sha256 "860cb5e614f56d9713891e9ad4bd228bb6cbfc8e046175ecf1c59f4292c8d768"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/layoutlint-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b8cc4e19bc5cf53fb7a5cde63bf6ed919217b97182684cbe1b51adfffa7d7f83"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/layoutlint-x86_64-unknown-linux-musl.tar.xz"
      sha256 "16400a66e3f3ce32e58810140d8f3874a3c2985c2d67e0b78f7a6c641755210f"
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
