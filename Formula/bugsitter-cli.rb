class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.0/bugsitter-2.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "67cf0e98718e115b45a0b9f14a9e72e3bbd27500ea655c6273a4d9665f66ee5d"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.0/bugsitter-2.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "4ce9a66de4e6e3a5b204fff2d23c81e887c07919eaf08cf60e0a27bd5b074763"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.0/bugsitter-2.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "362681610818d58a3180d174e4fd08487f4e1c5f089b9edb109a36d943087b9e"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.0/bugsitter-2.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0dd6d06faf61edf758b5df6b0004866ea038af527834d276e06fc5aaf76a316b"
    end
  end

  def install
    bin.install "bugsitter", "bugsitter-engine", "bugsitter-tui"
    bin.install "bombadil" if File.exist?("bombadil")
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
