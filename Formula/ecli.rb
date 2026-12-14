class Ecli < Formula
  desc "Run CO-RE eBPF programs packaged by eunomia-bpf from files or OCI images"
  homepage "https://github.com/eunomia-bpf/eunomia-bpf"
  url "https://github.com/eunomia-bpf/eunomia-bpf/releases/download/v1.0.46/ecli-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "7c42ede4c53f74a3217e7b33d130ebed46053df5809c73b85fa082bffd044039"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    # The release binary is an AppImage. Extract it so it runs without FUSE.
    chmod 0755, "ecli"
    system "./ecli", "--appimage-extract"
    libexec.install Dir["squashfs-root/*"]
    (bin/"ecli").write_env_script libexec/"AppRun", OWD: "${OWD:-$PWD}"
  end

  test do
    assert_match "ecli subcommands", shell_output("#{bin}/ecli --help")
    assert_match "run ebpf program", shell_output("#{bin}/ecli help run")
  end
end
