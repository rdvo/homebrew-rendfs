class Rendfs < Formula
  desc "Index, search and cut local video footage by words, meaning or picture"
  homepage "https://github.com/rdvo/rendfs"
  version "0.2.0-alpha.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/rdvo/rendfs/releases/download/v0.2.0-alpha.0/rendfs-0.2.0-alpha.0-aarch64-macos.tar.gz"
    sha256 "a2974407bda38325a4c4dd2e1a32139e39470b7a3a278ef110005f71a43ed0f0"
  end

  on_linux do
    on_arm do
      url "https://github.com/rdvo/rendfs/releases/download/v0.2.0-alpha.0/rendfs-0.2.0-alpha.0-aarch64-linux.tar.gz"
      sha256 "503844ce1afe7c645d34bdf16c83210106e9026d88ff7115acebbf5985168ce3"
    end
    on_intel do
      url "https://github.com/rdvo/rendfs/releases/download/v0.2.0-alpha.0/rendfs-0.2.0-alpha.0-x86_64-linux.tar.gz"
      sha256 "8b67755efe15c79583391a3ec97586d7e2d3539bd85191a62985659a1359f32c"
    end
  end

  depends_on "ffmpeg"

  def install
    bin.install "rendfs"
    pkgshare.install "docs", "schemas", "skills"
  end

  def caveats
    s = <<~EOS
      Run `rendfs doctor` to see what RendFS found.

      Optional, speech:     brew install whisper-cpp && rendfs setup
      Optional, meaning and picture search:
                            brew install llama.cpp && rendfs setup --pictures

      The agent skill is at #{opt_pkgshare}/skills/rendfs/SKILL.md
    EOS
    on_linux do
      s += <<~EOS

        Mounting needs FUSE from your distribution (Ubuntu: sudo apt install fuse3).
      EOS
    end
    s
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rendfs --version")
  end
end
