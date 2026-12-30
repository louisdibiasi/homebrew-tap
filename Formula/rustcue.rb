class Rustcue < Formula
  desc "Automatic language-agnostic subtitle synchronization"
  homepage "https://github.com/louisdibiasi/rustcue"
  version "0.6.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.6.0/rustcue-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "41bdfc648f5f32c8fcceea300f6af13c96b5edce91f74f87ad08c32805d3a9a1"
    end
    on_intel do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.6.0/rustcue-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "5882226102679bb1a9f2bfcf368918a720e63af9f8d5f70f002403079ba1f9c3"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/louisdibiasi/rustcue/releases/download/v0.6.0/rustcue-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c918492381ffba6371778d0dead2ccba147c3eaae84b46f16c4b7b6306ca0751"
  end

  def install
    bin.install "rustcue"
  end

  def caveats
    "Video and audio references need FFmpeg: brew install ffmpeg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustcue --version")

    cues = (1..8).map { |i| "#{i}\n00:00:#{format("%02d", i * 5)},000 --> 00:00:#{format("%02d", i * 5 + 2)},000\nLine #{i}\n" }
    (testpath/"ref.srt").write cues.join("\n")
    (testpath/"late.srt").write cues.join("\n").gsub("00:00:", "00:01:")
    system bin/"rustcue", "ref.srt", "late.srt", "fixed.srt"
    assert_match(/^00:00:0(4,99\d|5,00\d) -->/, (testpath/"fixed.srt").read)
  end
end
