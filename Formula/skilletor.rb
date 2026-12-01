class Skilletor < Formula
  desc "A package manager for agent skills."
  homepage "https://skilletor.bartoldi.xyz"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.3/skilletor-aarch64-apple-darwin.tar.xz"
      sha256 "7a9e0127ae8091a3a716b29ac6a891b08d1902fbc5815bf754c1f2580f2afc7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.3/skilletor-x86_64-apple-darwin.tar.xz"
      sha256 "d6755f98c1585aa17e1cd37a5b1b362a34077f37e1434ccd4992d1d23a87bb52"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.3/skilletor-aarch64-unknown-linux-musl.tar.xz"
      sha256 "bc8adc20401ef8bf356cc0bb95365df4a971b17c6eca503a86896f515a14332a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.3/skilletor-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b5caac8eaa3fe78fedf13f6d8d97dfaf0e15e57c161198a699ea2557f44bd7b1"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {
      skilletor: [
        "skl",
      ],
    },
    "aarch64-unknown-linux-gnu":          {
      skilletor: [
        "skl",
      ],
    },
    "aarch64-unknown-linux-musl-dynamic": {
      skilletor: [
        "skl",
      ],
    },
    "aarch64-unknown-linux-musl-static":  {
      skilletor: [
        "skl",
      ],
    },
    "x86_64-apple-darwin":                {
      skilletor: [
        "skl",
      ],
    },
    "x86_64-unknown-linux-gnu":           {
      skilletor: [
        "skl",
      ],
    },
    "x86_64-unknown-linux-musl-dynamic":  {
      skilletor: [
        "skl",
      ],
    },
    "x86_64-unknown-linux-musl-static":   {
      skilletor: [
        "skl",
      ],
    },
  }.freeze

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
      bin.install "skilletor"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "skilletor"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "skilletor"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "skilletor"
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
