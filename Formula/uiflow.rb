class Uiflow < Formula
  desc "Record and replay UI touch flows on a connected Android device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uiflow-aarch64-apple-darwin.tar.xz"
      sha256 "bd9a7800d5aeeb3282bd04102b66f841ec39ef8f80ec6eba8e7b07206dc2f59b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uiflow-x86_64-apple-darwin.tar.xz"
      sha256 "f91f5d1d0de7ebaf3c14827309144375d86dde72c21abe29d240cae3ba72901d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uiflow-aarch64-unknown-linux-musl.tar.xz"
      sha256 "c860f4dfe4b695b276653fd6f7238efcc029a5dbd9432171833ab686579eb631"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/uiflow-x86_64-unknown-linux-musl.tar.xz"
      sha256 "ff80f491be0dbce88011b5fd257fe0773415f0741e1ce1a1b02267628c885459"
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
      bin.install "uitest"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "uitest"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "uitest"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "uitest"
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
