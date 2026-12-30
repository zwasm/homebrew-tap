class Zwasm < Formula
  desc "From-scratch WebAssembly runtime in Zig (Wasm 3.0, WASI, JIT + AOT)"
  homepage "https://github.com/zwasm/zwasm"
  license "Apache-2.0"

  on_macos do
    # Only an arm64 binary is published, and this rejects Intel by name.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zwasm/zwasm/releases/download/v2.13.0/zwasm-macos-aarch64.tar.gz"
      sha256 "f47dd56924f142912b3cfb97d143e99f82fa19ea80e74ef9d1a7ffcf1d96181a"
    end

    # Deliberate duplicate, and not a candidate for cleanup. Homebrew resolves
    # a spec while *loading* the formula, well before `depends_on` runs, so an
    # Intel Mac with no url here dies with "formula requires at least a URL", a
    # backtrace, and an invitation to report a Homebrew bug. Giving Intel a url
    # lets the formula load so the requirement above can produce "Required:
    # arm64 architecture" instead. It is never fetched. Hoisting the url up to
    # `on_macos` to avoid repeating it fails `brew style`:
    # FormulaAudit/ComponentsOrder allows url only inside on_arm / on_intel.
    on_intel do
      url "https://github.com/zwasm/zwasm/releases/download/v2.13.0/zwasm-macos-aarch64.tar.gz"
      sha256 "f47dd56924f142912b3cfb97d143e99f82fa19ea80e74ef9d1a7ffcf1d96181a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zwasm/zwasm/releases/download/v2.13.0/zwasm-linux-x86_64.tar.gz"
      sha256 "ad87c6929dd5c7ce197f5d564349693f6fb4b7fdb83147cf7a159a5e6c8ea2c3"
    end
    on_arm do
      url "https://github.com/zwasm/zwasm/releases/download/v2.13.0/zwasm-linux-aarch64.tar.gz"
      sha256 "40d98faa4fa93136592d9ac2e37cf3a7f14e0455f2cdb01e713438bf018520e6"
    end
  end

  def install
    bin.install "zwasm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zwasm --version")
  end
end
