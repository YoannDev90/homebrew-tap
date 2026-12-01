class Logstream < Formula
  desc "Live Android log streamer - logcat, but actually nice"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/logstream-aarch64-apple-darwin.tar.xz"
      sha256 "17d08c5e83673cb3de5992c79bdb44c351a471f56b49630bccc741b1d665e767"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/logstream-x86_64-apple-darwin.tar.xz"
      sha256 "ec4d0aac13410f4b6b5f4a5dd60af266547a10f99c419c2d2093fb4a2e27be55"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/logstream-aarch64-unknown-linux-musl.tar.xz"
      sha256 "4468d26459cbe2cedfe3acd40aa58e09a6f3e0f62cd3c1a69c4798193e831441"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/logstream-x86_64-unknown-linux-musl.tar.xz"
      sha256 "720178695cf4b8d30898e9e5dcc87e298297e264bf2748235897eafd3d39858e"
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
      bin.install "logstream"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "logstream"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "logstream"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "logstream"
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
