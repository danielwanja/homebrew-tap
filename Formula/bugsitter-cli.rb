class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "3.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.0/bugsitter-3.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "94d51febe3271516a3c15fa3b5ef441644e4e0f23661c456e04d465972018d7f"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.0/bugsitter-3.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "8baa6ed422982bdc859c19667417ab2f7f0179cb6ef5b4b5e908ca5622bbbded"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.0/bugsitter-3.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eda9f4aaacd56ead8a9a62f827d388d096e652b98518acf42b4f0c8b69415605"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.0/bugsitter-3.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72d04bb89414370f20f58aee5c3337d999f0fe7843fdb28cbbab162e3593c327"
    end
  end

  def install
    bin.install "bugsitter", "bugsitter-engine", "bugsitter-tui"
    bin.install "bombadil" if File.exist?("bombadil")
    prefix.install "THIRD-PARTY-NOTICES.txt" if File.exist?("THIRD-PARTY-NOTICES.txt")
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
