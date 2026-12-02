class Iconkit < Formula
  desc "Material Symbols icon search and downloader — browse fonts.google.com/icons, fetch SVG or VectorDrawable"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/iconkit-aarch64-apple-darwin.tar.xz"
      sha256 "5a4b370e49dc2e22ebd452a5293b2dfc4bd656b7f5807657dbbe5619ff98b8c6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/iconkit-x86_64-apple-darwin.tar.xz"
      sha256 "3990e3a47111dff34f3aa8750cea76d11024b0db6a553d5737809fb3f9c87895"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/iconkit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f933c9aaf0873ad2bacddaa9e3e0fcd904f8a3ea0e5a13f2f0c4cad7f576b79f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/iconkit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "222a8121a14758218e0a617e8fab5479d753bf1469a19577a01aa53c50205b2b"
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
