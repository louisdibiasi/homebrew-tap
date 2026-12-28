class Rustcue < Formula
  desc "Automatic language-agnostic subtitle synchronization"
  homepage "https://github.com/louisdibiasi/rustcue"
  version "0.5.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.0/rustcue-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "67c336d7c79abee5662b81adc195857151a2662438a076f6bdb8cde917b13ad1"
    end
    on_intel do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.0/rustcue-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "ac58ed3e43a3cae54d64799a20787390ef75f3ebdf0502931432da3f1c9522b5"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.0/rustcue-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "351b93d262a1ca21a1821fb43b2e1e3739a9b0f5182d072b7e4322c4fa2ae740"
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
