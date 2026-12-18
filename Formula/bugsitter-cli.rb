class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "3.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.1/bugsitter-3.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "b7bcc70547e01f3328baa96075c826127615707547faa8f413448b143209bdbf"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.1/bugsitter-3.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "4302e119951dd8ce252e290c1883d37aa57431197a68cfbf085c18d7667e07c9"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.1/bugsitter-3.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca7b57ad309b8669188c1527e9f2355b6d5361ba0dbe9baf5756b638911bd9dc"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v3.0.1/bugsitter-3.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c1b5ae6feff6bacaf9e0537dc1b4d3f0d0f45691842cb8c32798a2fb710cbc3"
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
