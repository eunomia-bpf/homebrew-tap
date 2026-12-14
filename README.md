# eunomia-bpf Homebrew tap

Official Homebrew tap for eunomia-bpf projects.

## AgentSight

AgentSight is a system-wide AI agent tracing and monitoring tool powered by
eBPF.

```bash
brew tap eunomia-bpf/tap
brew install agentsight
```

Then run on Linux:

```bash
sudo agentsight top
```

## ecli

`ecli` runs CO-RE eBPF programs packaged by eunomia-bpf, from a local
`package.json` or an OCI image. The formula installs the Linux release binary
for x86_64 or aarch64.

```bash
brew tap eunomia-bpf/tap
brew install ecli
```

Then run on Linux:

```bash
sudo ecli run ghcr.io/eunomia-bpf/execve:latest
```

## ecc

`ecc` compiles an eBPF C program into the `package.json` that `ecli` runs. It
uses Homebrew's `llvm` for `clang` and `llvm-strip`.

```bash
brew install ecc
ecc minimal.bpf.c
sudo ecli run package.json
```

## Planned formulae

- `bpftime`: blocked on stable release assets or a reviewed source-build formula.
- `actplane`: add after release assets and install behavior are stable.
- `wasm-bpf`: add after release/version alignment.

## Notes

This tap is the official Homebrew route for eunomia-bpf projects. Formulae must
install a real tool and provide at least a working `--version` or `--help` test.
