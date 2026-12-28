# Written by scripts/release/formula.ts in ascribed-dev/ascribe for each release.
# Change that script, not this file.
class Ascribe < Formula
  desc "Documentation as code: Markdown with directives, checked and built"
  homepage "https://ascribed-dev.com"
  version "0.5.1"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/ascribed-dev/ascribe/releases/download/v0.5.1/ascribe-0.5.1-darwin-arm64.tar.gz"
      sha256 "a328dff9bfb19a24418636b86030f2af72ac1873f29247e66f9c6730dcfda18c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ascribed-dev/ascribe/releases/download/v0.5.1/ascribe-0.5.1-linux-arm64.tar.gz"
      sha256 "df73a4fbff37b748ce2418ac0a35f3542f8d14aaa16c35b17517618c81207dab"
    end
    on_intel do
      url "https://github.com/ascribed-dev/ascribe/releases/download/v0.5.1/ascribe-0.5.1-linux-x64.tar.gz"
      sha256 "deb30b4ac42f810f24a430a60ed1f61d1ac4d0b5d4538acd9d35de452a78cb1f"
    end
  end

  def install
    bin.install "ascribe"
  end

  test do
    assert_equal "ascribe #{version}", shell_output("#{bin}/ascribe --version").strip
  end
end
