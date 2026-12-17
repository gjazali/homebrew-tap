class Prison < Formula
  desc "Run processes in a per-project micro-VM, isolated from your machine"
  homepage "https://github.com/gjazali/prison"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v1.0.0/prison-v1.0.0-darwin-arm64.tar.gz"
      sha256 "d55371fb761e904d01de0e7d5cfd525806daeda78ed15b3802e98f7e2debdf0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gjazali/prison/releases/download/v1.0.0/prison-v1.0.0-linux-amd64.tar.gz"
      sha256 "706e72ce33b76c9dce13df2befbadfe123a9e67aff7499ada450155435e9d85f"
    end
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v1.0.0/prison-v1.0.0-linux-arm64.tar.gz"
      sha256 "34ffbcb73cf153cff7474601e789c89c98b366eb96bb104ae2dc5a20ffbfc0f4"
    end
  end

  def install
    bin.install "prison"
    if OS.mac?
      bin.install "prison-vz"
      pkgshare.install "prison-vz.entitlements"
    end
  end

  def post_install
    if OS.mac?
      system "/usr/bin/codesign", "--force", "--sign", "-",
             "--entitlements", "#{pkgshare}/prison-vz.entitlements",
             "#{bin}/prison-vz"
    end
  end

  def caveats
    unless OS.mac?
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
