class Rustcue < Formula
  desc "Automatic language-agnostic subtitle synchronization"
  homepage "https://github.com/louisdibiasi/rustcue"
  version "0.5.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.1/rustcue-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "abf1ac2d501cf3bdd07200fcbfa6f218ad95bbc7c929d44f08f49f10cdf80dca"
    end
    on_intel do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.1/rustcue-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "f1d72519de4d0e0f9132b1da40b854ac32dbb981b03adfca0539339ad9581114"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/louisdibiasi/rustcue/releases/download/v0.5.1/rustcue-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "384aeabdabb3b576eb3e38f62a94940fe107790375c17f27cfcc6ba8074ce6b6"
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
