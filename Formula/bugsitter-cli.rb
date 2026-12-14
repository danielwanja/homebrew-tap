class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.5.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.4/bugsitter-2.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "de5e1081d439af619ae67b4750948fb56138a71d17ff0a0ccaefb44530fd82bf"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.4/bugsitter-2.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "2f63041cff55bf95f5560423a87ddb8a83fe3468136b74b91090e2e82422430f"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.4/bugsitter-2.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fbace4e454685b80eeff1b9e8a2ee84bfda2435dca67e9c866b8e56682c30bea"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.5.4/bugsitter-2.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2bb95578cbcab06eed64a3dc806414d78988d1e1d577d6fddca6ecb85c8d917e"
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
