class Skilletor < Formula
  desc "A package manager for agent skills."
  homepage "https://skilletor.bartoldi.xyz"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.2.0/skilletor-aarch64-apple-darwin.tar.xz"
      sha256 "8897a760454be18cca1b0c0218661ed30485c0533bcedee4b1af5231104dddfa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.2.0/skilletor-x86_64-apple-darwin.tar.xz"
      sha256 "1e4197aed9a3d198c096105afcbf2882953b7c096f3d5bbf6dc8ebeaf944714d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.2.0/skilletor-aarch64-unknown-linux-musl.tar.xz"
      sha256 "13bc84826292c142fc61ec1ba93228eaea40da221cd5501e2b6eb51da4b885cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.2.0/skilletor-x86_64-unknown-linux-musl.tar.xz"
      sha256 "000c0d20be058846b7cf0cc1a5b3df0ee5f95b2af819af77987572d24568e353"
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
