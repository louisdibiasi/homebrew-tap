class Rustcue < Formula
  desc "Automatic language-agnostic subtitle synchronization"
  homepage "https://github.com/louisdibiasi/rustcue"
  version "0.7.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.7.0/rustcue-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "f5f067fb2cc8038b5e613b0ba1dcebc9752439895dc7f7750fd9b13b3f662cef"
    end
    on_intel do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.7.0/rustcue-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "16d6f7a6752a1889463b89684c73d8a6556ee781ad29343b23f2cf626af8c55b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.7.0/rustcue-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6343622b83056253bf478259e43f1b289429a708b38332642c7e34e4d490b19d"
    end
    on_intel do
      url "https://github.com/louisdibiasi/rustcue/releases/download/v0.7.0/rustcue-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b1056d87e82272331c27f6e2a28d8b9298714ab82866bce79ab1c977cd25ce0"
    end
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
