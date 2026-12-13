class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.0/bugsitter-2.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "1e1d115f89dce73d107636180acd006a107dcca43b58c710a4ba1af19b30d3f0"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.0/bugsitter-2.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "fffb178d73bd95725a9932cd199379f03159ba12747087c5ab22d34f77509c32"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.0/bugsitter-2.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ddd061291b19974c039397bfc6a1274c2d19023cf75c48204f3735c44c08d350"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.0/bugsitter-2.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae4367ee2cf338248f03f1e07dd3f9cd452d3e1ce2c134eacaa04c82efe698cf"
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
