class Resclean < Formula
  desc "Dead res/ resource detector for Android projects — CI gate"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/resclean-aarch64-apple-darwin.tar.xz"
      sha256 "b08a8ff8c47f863e2ea014e4fe289dd31584e48adcad73d6fbe18ac32c4626f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/resclean-x86_64-apple-darwin.tar.xz"
      sha256 "59635f23c3de4b3842e33fb3576b6bacc101a19bbb60cdcb29f712417cfe4200"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/resclean-aarch64-unknown-linux-musl.tar.xz"
      sha256 "caea2a47732edbd1eea4a4f322cf934516351bed402a26d82b192241e4ebd033"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/resclean-x86_64-unknown-linux-musl.tar.xz"
      sha256 "7090601fc91cdee6307c7c7b9def7b00fe52e29235c3d6dba4074b5dca740b49"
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
      bin.install "resclean"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "resclean"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "resclean"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "resclean"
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
