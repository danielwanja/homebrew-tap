class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.7.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.2/bugsitter-2.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "1e66b652f0bf4f1628b40cfd0097476ff057619de768a076f2abbf70d433cfc4"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.2/bugsitter-2.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "ae50d3e404ec6c0b11c99da9ea0f73eff1d7db7a4d068f11c19e84cfd0d09c15"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.2/bugsitter-2.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a7dbb54eeb0e4b53b0c9326400bf74456fd2a002a4f743fbc7ec6f454482e26"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.2/bugsitter-2.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5fb613ce99b99706b23f487e47d6b6bb77dabbe3af81cac20b1e959928ff5d1d"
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
