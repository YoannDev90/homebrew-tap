class Resclean < Formula
  desc "Dead res/ resource detector for Android projects — CI gate"
  homepage "https://github.com/YoannDev90/android-tools"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/resclean-aarch64-apple-darwin.tar.xz"
      sha256 "60d1b3f0da9e1e043cff656e989a3c90d5f89639265fc0d20a9b2346b0efbedb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/resclean-x86_64-apple-darwin.tar.xz"
      sha256 "4268df9d4971eebfd7c2fcce7d3778e37ea5e7322f51b242c746f0260284eaf8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/resclean-aarch64-unknown-linux-musl.tar.xz"
      sha256 "aec1423f7fe347873a0ae1557ab126afbcdb4511f141f69b66a9c3464cf403a4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/YoannDev90/android-tools/releases/download/v1.0.1/resclean-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b095417cc48a36d3cb917f6f3180238e2302b403fdee76367ea7a51163e87f6f"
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
      bin.install "resclean"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "resclean"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "resclean"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "resclean"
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
