class Prison < Formula
  desc "Run processes in a per-project micro-VM, isolated from your machine"
  homepage "https://github.com/gjazali/prison"
  version "0.9.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v0.9.9/prison-v0.9.9-darwin-arm64.tar.gz"
      sha256 "1c2398f223c205baf1622b5cd5b39c0da944fe974c65461d093af2b06cd21587"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gjazali/prison/releases/download/v0.9.9/prison-v0.9.9-linux-amd64.tar.gz"
      sha256 "324f419c3fd8b2881beb7ce460301e068b2478bde47d101e60cb73cf3420971e"
    end
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v0.9.9/prison-v0.9.9-linux-arm64.tar.gz"
      sha256 "5eb4d1275389280c1c96b8c178ff5f4425f1453297c91c0e9d60a8c9c9f29ecc"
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
