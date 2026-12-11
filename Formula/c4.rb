# Template for the c4 formula in https://github.com/jvhoven/homebrew-tap.
# scripts/update-tap.sh fills in 1.3.0 and 1a1cfa2d4efb0e7b3d0ea3ba2e6015c8e13bc7c5906a0adf8f10e530c7ffd407 on every release;
# edit this file, not the copy in the tap.
class C4 < Formula
  desc "Read and edit C4 Studio architecture models from the command line"
  homepage "https://github.com/jvhoven/homebrew-tap"
  url "https://github.com/jvhoven/homebrew-tap/releases/download/c4-studio-v1.3.0/c4-1.3.0-macos-arm64.tar.gz"
  version "1.3.0"
  sha256 "1a1cfa2d4efb0e7b3d0ea3ba2e6015c8e13bc7c5906a0adf8f10e530c7ffd407"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "c4"
    # The agent skill that teaches Claude Code (and others) to use c4.
    pkgshare.install "skills"
  end

  def caveats
    <<~EOS
      The agent skill for c4 is in:
        #{opt_pkgshare}/skills/c4-model
      Copy that folder to ~/.claude/skills/ to use it with Claude Code.
    EOS
  end

  test do
    system bin/"c4", "--help"
    system bin/"c4", "-f", testpath/"m.c4.json", "init"
    assert_path_exists testpath/"m.c4.json"
  end
end
