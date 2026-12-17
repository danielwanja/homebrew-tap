class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.7.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.3/bugsitter-2.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "b84901e3e36d75062693f6f101a9142c52e96a6541b858cdc899d4ea5eac59f8"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.3/bugsitter-2.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "675add995c5c4c5ec2c484d1e737be4c2e61cf5a0ff7ed40cd0a4a4018256820"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.3/bugsitter-2.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "affb2bc8b3f1961e45d1077a7837ceb5282f6f75f98fe53a74a6804bc3544b5a"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.3/bugsitter-2.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9007d5eb34aa3c4efa317197d95d535ea432eb8b7bab8756b720de6554577cc"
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
