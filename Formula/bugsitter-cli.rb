class BugsitterCli < Formula
  desc "Bugsitter's command line: plain-English checks of web apps, replayed in a real browser"
  homepage "https://bugsitter.com/"
  version "2.6.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.3/bugsitter-2.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "21e307b746a5b5376f10cab3eed9ad435180f729f9fac9223d92e0305677b6ce"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.3/bugsitter-2.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "b88efc94c57b484fe3443320608c4496e907e6cedc453a623aefbbf6d39b763d"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.3/bugsitter-2.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aea0de37d2834dcccf346b541065e06a2fba395a2f40c8353392fb8b019294aa"
    else
      url "https://github.com/danielwanja/bugsitter-releases/releases/download/cli-v2.6.3/bugsitter-2.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92b91113c317b149b93d98f481ff5ef2520159392df20ea66306aabea848694f"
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
