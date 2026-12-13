class Prison < Formula
  desc "Run processes in a per-project micro-VM, isolated from your machine"
  homepage "https://github.com/gjazali/prison"
  version "0.9.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v0.9.8/prison-v0.9.8-darwin-arm64.tar.gz"
      sha256 "ae0babc5f33905c8efc6b90624c98b9b2615ff1530f74e22d64057a6ac2c9f3d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gjazali/prison/releases/download/v0.9.8/prison-v0.9.8-linux-amd64.tar.gz"
      sha256 "ba8c8e9e707d61914a35887da6495ce9f3c7f159360414db14a3e5959b2c8197"
    end
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v0.9.8/prison-v0.9.8-linux-arm64.tar.gz"
      sha256 "4d0b00b245a4a7d5b0a87c0eb701f40e67e71c56d96fe2d8138f4d0bcee79e56"
    end
  end

  def install
    bin.install "prison"
  end

  def caveats
    if OS.mac?
      <<~EOS
        Prison requires Apple's Container runtime on macOS:
          brew install container
          container system start --enable-kernel-install
      EOS
    else
      <<~EOS
        Prison on Linux requires KVM (/dev/kvm), Firecracker, BuildKit,
        nfs-kernel-server, and nftables. Run `prison doctor` to check setup.
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prison --version")
  end
end
