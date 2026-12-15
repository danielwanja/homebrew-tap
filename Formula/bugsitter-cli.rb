class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.6.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.4/bugsitter-2.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "7f48d4a1a3111dc4635a49f8297e254e73594f2d071a22305d5bfe56fb8f0a76"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.4/bugsitter-2.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "d2716dab4d9daccd6dda2bfa0d38ff951ddd52a6f2a06176975308afccfa0549"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.4/bugsitter-2.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2ae09b439c8861f2dcbdfe4d152978f0055717f891f0ca14ad510f871c829e8"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.4/bugsitter-2.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "532a585fc2d1a3e923fb04de0810c0a3e8d74454985b8de97f69c9d7796c36c3"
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
