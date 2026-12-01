class Uitest < Formula
  desc "Record and replay UI touch flows on a connected Android device"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/uitest-aarch64-apple-darwin.tar.xz"
      sha256 "e3f0379670e603d902ef9c281433b59bfbdb158b5b4aca79bc2e8dc702750389"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/uitest-x86_64-apple-darwin.tar.xz"
      sha256 "829440f799e094eb8a69ddb8f5a40d514d75656b097921d4c3390f97a3fea419"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/uitest-aarch64-unknown-linux-musl.tar.xz"
      sha256 "e78c644dadc9cedc96472b499230fc3ae0acbb23bc5c15c80c32c1f03e4ffa13"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/uitest-x86_64-unknown-linux-musl.tar.xz"
      sha256 "32b08305881eec0bbdec7585b855f4a735f88ef93e6ba9b1c9a8d9366fa82f8a"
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
