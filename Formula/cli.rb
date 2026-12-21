class Cli < Formula
  desc "Beeper CLI"
  homepage "https://developers.beeper.com/desktop-api/"
  license "MIT"
  version "0.6.8"

  on_arm do
    url "https://github.com/beeper/cli/releases/download/v0.6.8/beeper-cli-0.6.8-macos-arm64.zip"
    sha256 "6211a6f1dbdb19b6494b48f61321cfaa74900662f762e31f24f0ca327a7df0cc"
  end

  on_intel do
    url "https://github.com/beeper/cli/releases/download/v0.6.8/beeper-cli-0.6.8-macos-x64.zip"
    sha256 "dda2310bb911e4583c7a2d3e30135c2f942861c245bce05d69fd6afb414a2766"
  end

  def install
    bin.install "beeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beeper --version")
  end
end
