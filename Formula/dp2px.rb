class Dp2px < Formula
  desc "px ↔ dp ↔ sp converter — offline, or against the device's real density"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/dp2px-aarch64-apple-darwin.tar.xz"
      sha256 "40737ded70afc5c808b2934af7008e69d1da7f6584f1774241531e1f375176e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/dp2px-x86_64-apple-darwin.tar.xz"
      sha256 "2ef40514083444030c19d4c716d2ece723503663ec367ed9f6b04e07972944a4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/dp2px-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d82e22c2f6016583600d7d493a06e716215ed9020e38f416ff5c1945ec983bd6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/dp2px-x86_64-unknown-linux-musl.tar.xz"
      sha256 "10a71ad11b4217fa2860f26694d445e54b39cca14ac0d8f3adb74f9e94706f0a"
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
      bin.install "dp2px"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dp2px"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dp2px"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dp2px"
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
