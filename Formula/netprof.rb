class Netprof < Formula
  desc "Sample per-interface network throughput on the connected Android device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/netprof-aarch64-apple-darwin.tar.xz"
      sha256 "27f764ffad7c12a4777cd818d64cb0de5ad2ba4d3a101c76c0c6ff1c8d247de6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/netprof-x86_64-apple-darwin.tar.xz"
      sha256 "41af948be4b5c54cb9e1fd9e600768c24d0a2f79717dbfd7c091192530142fa1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/netprof-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f52029d2d9f4736d9a2f5b93126188288687d2a28e67212ccdcd6e8cf11d39ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/netprof-x86_64-unknown-linux-musl.tar.xz"
      sha256 "fe78ffbcb8d3137ce43cf35a25cc084625135107be96e469c0d6cf84700558ea"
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
      bin.install "netprof"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "netprof"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "netprof"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "netprof"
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
