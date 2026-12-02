class Skilletor < Formula
  desc "A package manager for agent skills."
  homepage "https://skilletor.bartoldi.xyz"
  version "0.3.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.5/skilletor-aarch64-apple-darwin.tar.xz"
      sha256 "331fd47bf25b2350d3a1a99e23b929aba4c14d617ee1aade1a5bc82abaadfc44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.5/skilletor-x86_64-apple-darwin.tar.xz"
      sha256 "38f3c7d1b3563d08535e770e885f26742875995454a4e0a8d6e62e173ef4c915"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.5/skilletor-aarch64-unknown-linux-musl.tar.xz"
      sha256 "4ff218e324c52f3cb73a32d6c6d204de44bb6e882f1465f6c6ae163ba3f3cc4e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.3.5/skilletor-x86_64-unknown-linux-musl.tar.xz"
      sha256 "75dcb518580b543604e76bf6cef142f1b47499d8c63a1b726e1807779ccbd543"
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
