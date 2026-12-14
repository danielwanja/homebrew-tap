class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.0/bugsitter-2.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "755b8b26d508542476eb8a9084321d9a38f57a106a4bb2c9794dce7d28277d14"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.0/bugsitter-2.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "3d0d57b3ce2c8fb56d5d7d7ee69d2ab434f43da4b9670eb1e2f4ffb7c8995a41"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.0/bugsitter-2.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d4a96d9d4b63ebaee8957ba873614ea3c8a76574fe856d35d6e1d27a38d64c2"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.0/bugsitter-2.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94f807450105ab6824e19998b0ced8452d5e980935e4ef65e27be5346d4595f3"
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
