# Written by scripts/release/formula.ts in ascribed-dev/ascribe for each release.
# Change that script, not this file.
class Ascribe < Formula
  desc "Documentation as code: Markdown with directives, checked and built"
  homepage "https://ascribed-dev.com"
  version "0.5.0"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/ascribed-dev/ascribe/releases/download/v0.5.0/ascribe-0.5.0-darwin-arm64.tar.gz"
      sha256 "9a4dbb9a647bbf478fc23f6fcd61433ea5c02b5fb9c508e3a2df6d93eab3f523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ascribed-dev/ascribe/releases/download/v0.5.0/ascribe-0.5.0-linux-arm64.tar.gz"
      sha256 "a7158a43604c8e4f77178a0b1a2b7740448b3f7e5b2d933c1db0fea35d0c3351"
    end
    on_intel do
      url "https://github.com/ascribed-dev/ascribe/releases/download/v0.5.0/ascribe-0.5.0-linux-x64.tar.gz"
      sha256 "9a336ecd344fecf351b4ab013cb4aa2017ec0d7d5ad6322f6d8b762df10a751f"
    end
  end

  def install
    bin.install "ascribe"
  end

  test do
    assert_equal "ascribe #{version}", shell_output("#{bin}/ascribe --version").strip
  end
end
