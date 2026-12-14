class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.5.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.3/bugsitter-2.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "20c823bb38014f0cb605d741775fca296ed4130bb63ca2b2abe91a5dc7dcb672"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.3/bugsitter-2.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "cdc92e45ecac9abf3e0091846e3545969732c80f743fc849006c2d67c7d610cc"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.3/bugsitter-2.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef4a45694fcbe3d15ef6829e49f1eb71a55eba2aa4f600d1eb3019eedf3d43ae"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.3/bugsitter-2.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2a52a21480a52f0c319418a2d5d275e39ab25a2f0208e1d245ed31e2ee9f8c5"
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
