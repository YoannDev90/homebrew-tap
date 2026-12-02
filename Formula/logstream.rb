class Logstream < Formula
  desc "Live Android log streamer - logcat, but actually nice"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/logstream-aarch64-apple-darwin.tar.xz"
      sha256 "58e5c92eeeaaf912e1f171ee5ed98cfc365bf993e10691f809e3bbcc32c2fb0f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/logstream-x86_64-apple-darwin.tar.xz"
      sha256 "cb462bc1b018237761029c22d0438f80af72c058c8449694c25ea57418a4f3f1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/logstream-aarch64-unknown-linux-musl.tar.xz"
      sha256 "e125b238ac96ba51e5b059505b1a59f9f967fde8620cef1dd655ec3a120ae946"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/logstream-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e89dbbdb21e879c29ec995a1720c2789c371d72198e81d0578d1449d5709bdbb"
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
