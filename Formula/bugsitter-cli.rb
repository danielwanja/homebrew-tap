class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.7.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.1/bugsitter-2.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "73b351e05ec0a6041c5dd0414f3e0ba6cd756ac2120282d780ebcdbceca0a926"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.1/bugsitter-2.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "a6ce19b696a17712df584fb5e34fcf88cb9d87bff672b38dea66db311fd7c560"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.1/bugsitter-2.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e29a26dae75eca81965e61a90c9814b88e063a8231eff79fef86134b7265035"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.7.1/bugsitter-2.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8def0432ee0b3a51aa446f811165a1bb081a2da8ee8df78d6ac3730b4215fb8a"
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
