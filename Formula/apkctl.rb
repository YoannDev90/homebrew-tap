class Apkctl < Formula
  desc "App lifecycle over adb — install APKs, grant permissions, clear data/cache, restart, kill, uninstall, deep links"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkctl-aarch64-apple-darwin.tar.xz"
      sha256 "8c6cd6724b49d832009e1680aa894555440f015b6294d1be33ac893434183140"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkctl-x86_64-apple-darwin.tar.xz"
      sha256 "82e68e6ebb62fb7d2dbdacbee63b15f6392901fa303bcee42bb531a7020e4eb0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkctl-aarch64-unknown-linux-musl.tar.xz"
      sha256 "edfdaf15c382abca1804b1932cb4130628400c58ae53e45a225e97b0d00c1068"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/apkctl-x86_64-unknown-linux-musl.tar.xz"
      sha256 "f95e28c601fd504ff31e24985337a7587f9b849357746f4fc9b3d4bf2907704f"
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
      bin.install "apkctl"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "apkctl"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "apkctl"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "apkctl"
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
