class Skilletor < Formula
  desc "A package manager for agent skills."
  homepage "https://skilletor.bartoldi.xyz"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.0/skilletor-aarch64-apple-darwin.tar.xz"
      sha256 "1b4a82ae91d36ca98171355dd08583e45d8d310daf96006617cbebc293dc750c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.0/skilletor-x86_64-apple-darwin.tar.xz"
      sha256 "b6557c0fa7a7409fcd285e9b7f1e808fe1b0e5a69946274df1f1baf1241ba58f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.0/skilletor-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f09b9c37561791afcf124f51d3affd5cf7118b6824f6635c17d8c63b8e23fa47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.0/skilletor-x86_64-unknown-linux-musl.tar.xz"
      sha256 "29471f4f87b69c3d282988a7875e2a465cfe018df26deb368649b8e17587e500"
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
