class Prison < Formula
  desc "Run processes in a per-project micro-VM, isolated from your machine"
  homepage "https://github.com/gjazali/prison"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v1.0.1/prison-v1.0.1-darwin-arm64.tar.gz"
      sha256 "6750b543f16f11eb4ebd50e3981386ce1e2d5c893736c13c24495be309edabc1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gjazali/prison/releases/download/v1.0.1/prison-v1.0.1-linux-amd64.tar.gz"
      sha256 "b3422997cface62e1a203883cd2cbd32133e0a88716dd24da8ce952970fcd71b"
    end
    on_arm do
      url "https://github.com/gjazali/prison/releases/download/v1.0.1/prison-v1.0.1-linux-arm64.tar.gz"
      sha256 "2845e3f4657b777a350abebe8b5b62f605b4e621b0d19e194029f2b4e7f9fb67"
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
