class Rustcue < Formula
  desc "Automatic language-agnostic subtitle synchronization"
  homepage "https://github.com/louisdibiasi/rustcue"
  version "0.5.2"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.2/rustcue-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "d3f983f78217e255c6e4b2dcc7d4275b5254e962878597bbd7c452b915c5fd35"
    end
    on_intel do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.2/rustcue-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "35f31c79256c1dbf92d278bb89191cc0c064470690209fdc9a1a9209a4727f35"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.2/rustcue-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f6d0796c400cf45b9e0536067d29b06d7cafaf444a292fd37d90674655a248f1"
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
