class Skilletor < Formula
  desc "A package manager for agent skills."
  homepage "https://skilletor.bartoldi.xyz"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.1/skilletor-aarch64-apple-darwin.tar.xz"
      sha256 "1efffbbf81660d0decc6c228c8bbfb81fdd8eb6bdc4fa229b3966357cbf2502c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.1/skilletor-x86_64-apple-darwin.tar.xz"
      sha256 "0ff98e555d040d36c16da28ad9c2893783aad8b5e183a58049d916bc3efffa77"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.1/skilletor-aarch64-unknown-linux-musl.tar.xz"
      sha256 "052c232cc431b19cc5e01aa49006e3dfbde2c3e5850d5b8129457d438e496ec2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wintermuteturbo/skilletor-releases/releases/download/v0.1.1/skilletor-x86_64-unknown-linux-musl.tar.xz"
      sha256 "ce9b408950eab82a5453ae6de219139ce1199767228c5b31a4ef55c17e248d07"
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
