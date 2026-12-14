class Ecc < Formula
  desc "Compile eBPF C programs into eunomia-bpf packages that ecli runs"
  homepage "https://github.com/eunomia-bpf/eunomia-bpf"
  if Hardware::CPU.arm?
    url "https://github.com/eunomia-bpf/eunomia-bpf/releases/download/v1.0.46/ecc-aarch64"
    sha256 "a08f97902968fa5d503ed8a9a16537798ec26a395e2d536eb28251158facb533"
  else
    url "https://github.com/eunomia-bpf/eunomia-bpf/releases/download/v1.0.46/ecc-x86_64"
    sha256 "8984b56e1380f020062b6501719e7df80e9b87c5ae78fd532aec14111dc22950"
  end
  license "MIT"

  depends_on :linux
  depends_on "llvm"

  def install
    # The release binary is an AppImage. Extract it so it runs without FUSE.
    appimage = Hardware::CPU.arm? ? "ecc-aarch64" : "ecc-x86_64"
    chmod 0755, appimage
    system "./#{appimage}", "--appimage-extract"
    libexec.install Dir["squashfs-root/*"]
    # ecc runs `clang` and `llvm-strip` from PATH; use Homebrew's LLVM.
    (bin/"ecc").write_env_script libexec/"AppRun",
      OWD:  "${OWD:-$PWD}",
      PATH: "#{formula_opt_bin("llvm")}:${PATH}"
  end

  test do
    (testpath/"minimal.bpf.c").write <<~C
      #include "vmlinux.h"
      #include <bpf/bpf_helpers.h>

      char LICENSE[] SEC("license") = "Dual BSD/GPL";

      SEC("tp/syscalls/sys_enter_write")
      int handle_tp(void *ctx)
      {
        bpf_printk("write\\n");
        return 0;
      }
    C
    system bin/"ecc", "minimal.bpf.c"
    assert_path_exists testpath/"minimal.bpf.o"
    assert_match "handle_tp", (testpath/"package.json").read
  end
end
