class Iconkit < Formula
  desc "Material Symbols icon search and downloader — browse fonts.google.com/icons, fetch SVG or VectorDrawable"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/iconkit-aarch64-apple-darwin.tar.xz"
      sha256 "fe73fb8e43f88a84da6d68b025ad5ecd5c743817bc24553d8ee9239903e4adbc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/iconkit-x86_64-apple-darwin.tar.xz"
      sha256 "042e8d88a90808d28c63f72e1f145b7e9e28ff416531c00b30ce706722372e78"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/iconkit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "ba5fcab5d4d877331a2c3665863f40e7f365cdf9d8bbaf7582d0f4bcdf2a27e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.0/iconkit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "3dcc3608614223215f05eb1ac691966ac4df332bdd5f34d9cc59f77182fc78a8"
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
      bin.install "iconkit"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "iconkit"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "iconkit"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "iconkit"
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
