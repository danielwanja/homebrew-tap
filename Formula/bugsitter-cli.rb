class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.1/bugsitter-2.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "212744d4cbe555c0d6de06ea2a17ed09f08b241f993e0826bacfe44f7237e5b0"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.1/bugsitter-2.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "4b620e13dcd614651d4413bf45320db8b377b4ed1b86d4c7ad0907cd1e4ae4f4"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.1/bugsitter-2.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a59528527313038aa8f1767a52f3deeebd9a9df75c2fd2a74ef186a6f85854cd"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.1/bugsitter-2.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73e01660dfe4a2e9eac5d421d8a40f50bf93ba01f7fbfaed1049b976cead8fa8"
    end
  end

  def install
    bin.install "bugsitter", "bugsitter-engine", "bugsitter-tui"
  end

  def caveats
    <<~EOS
      Next: bugsitter setup   (downloads the browser checks use; on Linux add --with-deps)
      On a Mac with the app (brew install --cask danielwanja/tap/bugsitter) you already
      have this command line: the app's cask links it.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bugsitter --version")
  end
end
