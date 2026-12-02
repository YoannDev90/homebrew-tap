class Scenediff < Formula
  desc "Visual regression diff of two screenshots, files or device captures"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/scenediff-aarch64-apple-darwin.tar.xz"
      sha256 "2c149a9be22ca027d1affab7a6e31ccd63c5bcc00a73c8c2bdfef5aee007bd7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/scenediff-x86_64-apple-darwin.tar.xz"
      sha256 "641b6c77bc170e71d94d72aa4bbe8011d11fd770d023b240a7ebe084270da42a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/scenediff-aarch64-unknown-linux-musl.tar.xz"
      sha256 "4f28abc3d5492d68d679d92baf5d2f3bcdf65d2af8a6d40949b38aebe6a82590"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/scenediff-x86_64-unknown-linux-musl.tar.xz"
      sha256 "77af85a1c6ab1c3c065fa76be9d32d9e7eb465f0f08cdf22f7fb9e4af0095fe2"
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
      bin.install "scenediff"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "scenediff"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "scenediff"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "scenediff"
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
