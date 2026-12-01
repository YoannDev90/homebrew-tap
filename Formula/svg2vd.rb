class Svg2vd < Formula
  desc "SVG → Android VectorDrawable XML converter — pure, no device, no Android SDK"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/svg2vd-aarch64-apple-darwin.tar.xz"
      sha256 "9b052961343581b467a91e4bd601c3193e6a11e0f78fbd87f3f6a9d1e7a6b0ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/svg2vd-x86_64-apple-darwin.tar.xz"
      sha256 "8090b4e782c7868ca68ea984ac349eca9f304045d572a92297d61845cc52fce9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/svg2vd-aarch64-unknown-linux-musl.tar.xz"
      sha256 "e35c833a7dfd479e7abef51199a877845af31ba581d926d23dac0221fa615315"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/svg2vd-x86_64-unknown-linux-musl.tar.xz"
      sha256 "bd4963b748abeeb25de4a5bd76d8e7a82f819baa86416dd8ad85e77e50c0d8bd"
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
