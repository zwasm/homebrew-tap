class Zwasm < Formula
  desc "From-scratch WebAssembly runtime in Zig (Wasm 3.0, WASI, JIT + AOT)"
  homepage "https://github.com/zwasm/zwasm"
  license "Apache-2.0"

  on_macos do
    # Only an arm64 binary is published, and this rejects Intel by name.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zwasm/zwasm/releases/download/v2.12.2/zwasm-macos-aarch64.tar.gz"
      sha256 "b5043dfc5b9acccaa1fd21ef7c94b18a1df8525b21a88ba895b71700674fd816"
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
      url "https://github.com/zwasm/zwasm/releases/download/v2.12.2/zwasm-macos-aarch64.tar.gz"
      sha256 "b5043dfc5b9acccaa1fd21ef7c94b18a1df8525b21a88ba895b71700674fd816"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zwasm/zwasm/releases/download/v2.12.2/zwasm-linux-x86_64.tar.gz"
      sha256 "0edbf2b8e1e5214b41bd3a757ec753386f17d33f3fbf596d10dc4ccd333aff17"
    end
    on_arm do
      url "https://github.com/zwasm/zwasm/releases/download/v2.12.2/zwasm-linux-aarch64.tar.gz"
      sha256 "1553a7abb8a0096c05f41060c916b5e3f31d79573d33c19a521f4e2ce33af2fe"
    end
  end

  def install
    bin.install "zwasm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zwasm --version")
  end
end
