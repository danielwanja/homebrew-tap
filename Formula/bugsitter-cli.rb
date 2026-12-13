class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.5.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.2/bugsitter-2.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "e7beb5539755c6bd64d70d09269bcfd2a20775e6fdb5deceafa232fa441fbeeb"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.2/bugsitter-2.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "68fffae4bbdd0474b0269b651a4d72f2c16646da57190f91633797d30b66d44c"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.2/bugsitter-2.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05d3409c9e7185b87ac8bc528d3479c39a587d25cc0166191e9f6c4ff2bda865"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.2/bugsitter-2.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a27d60941c3562065f45db043d6bee4d5bb56afebe28b0ad900df6201e475f4"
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
