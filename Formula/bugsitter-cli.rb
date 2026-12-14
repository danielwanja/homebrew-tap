class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.1/bugsitter-2.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "8df76801f413797307e88a35277099e72bf26edc3dd0eecf156dd47eb48e9d8e"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.1/bugsitter-2.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "5bf25f387c58b8f72042aa5f3103daccc97fd009e652faabc3fafe403662acde"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.1/bugsitter-2.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0930832249560bcda84c3cd7e35bea5baa3d3122138bee4c365b9e5c8a6f8132"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.1/bugsitter-2.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1014fcaf0c79042ac2a8108926ec7bd7129dfbe675b45b7b65e15905c7d43c53"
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
