class Svg2vd < Formula
  desc "SVG → Android VectorDrawable XML converter — pure, no device, no Android SDK"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/svg2vd-aarch64-apple-darwin.tar.xz"
      sha256 "04665077978c02d629f9e6707f946fba3558ff7f3be5357693e7ba920af8dae3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/svg2vd-x86_64-apple-darwin.tar.xz"
      sha256 "bc7f6ca4e837cf198cc2e47dec2a7d12c59118e36d4d7ed1139be8417488c706"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/svg2vd-aarch64-unknown-linux-musl.tar.xz"
      sha256 "a53b81c79f51d66ef451cbdbee0dbef942463ba529c7074fc4f81bf485c6f34c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/svg2vd-x86_64-unknown-linux-musl.tar.xz"
      sha256 "9dc1ae43c9e0853ca29d0305e8e6084210b57af255e48e6a4ba145e89a563cb1"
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
      bin.install "svg2vd"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "svg2vd"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "svg2vd"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "svg2vd"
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
