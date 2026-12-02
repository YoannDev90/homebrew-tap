class Apkctl < Formula
  desc "App lifecycle over adb — install APKs, grant permissions, clear data/cache, restart, kill, uninstall, deep links"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkctl-aarch64-apple-darwin.tar.xz"
      sha256 "b7a9ca9dff6ca9de403534dcc3a6546870fa78c6eaec9bd91d217077b183edcb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkctl-x86_64-apple-darwin.tar.xz"
      sha256 "c37bf0ec63811d4ed166596c97371c80af87f2ca764b647eb035f0db291433d6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkctl-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7ee969dea0005a4886b0a392f12e19ee3019c8f575923c261024147800179003"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/apkctl-x86_64-unknown-linux-musl.tar.xz"
      sha256 "599c2ff00b4dc2baefb16600aae368502697d8f77c7d5ed7c23f0d7836cd6ade"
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
