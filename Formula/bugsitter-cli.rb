class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.6.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.2/bugsitter-2.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "ddcc5169d154bd1550bea774b2d81620e3088d7e31d305bfcad20845f5e13e2d"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.2/bugsitter-2.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "b36e05013dd4796fba274317ee0c2ac81071612df6c74b2737cd16915917cbae"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.2/bugsitter-2.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe11cb5999056426b2f4c237fb9e2d3c667915ab495424ce20dc2bbbff60ffdf"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.2/bugsitter-2.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bafbd5cb062c3feb6a8c8ea608dec63445e8a07263e48e6a5a9c6416f205c2fa"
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
