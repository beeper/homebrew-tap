class Cli < Formula
  desc "Beeper CLI"
  homepage "https://developers.beeper.com/desktop-api/"
  license "MIT"
  version "0.6.6"

  on_arm do
    url "https://github.com/beeper/cli/releases/download/v0.6.6/beeper-cli-0.6.6-macos-arm64.zip"
    sha256 "1a816be845b2bc7f441ed9677dba6117b19e1738f4210969ed814892c90ab028"
  end

  on_intel do
    url "https://github.com/beeper/cli/releases/download/v0.6.6/beeper-cli-0.6.6-macos-x64.zip"
    sha256 "0b9023abbe1c175f50a103980b699954eb772681a7160533c0ec34ca718dd314"
  end

  def install
    bin.install "beeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beeper --version")
  end
end
