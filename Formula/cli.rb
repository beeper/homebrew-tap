class Cli < Formula
  desc "Beeper CLI"
  homepage "https://developers.beeper.com/desktop-api/"
  license "MIT"
  version "0.6.10"

  on_arm do
    url "https://github.com/beeper/cli/releases/download/v0.6.10/beeper-cli-0.6.10-macos-arm64.zip"
    sha256 "4fe6c7bb9528e1370fed1e3e68f0a1d82619ece72eb7f89216a8c937df1e7166"
  end

  on_intel do
    url "https://github.com/beeper/cli/releases/download/v0.6.10/beeper-cli-0.6.10-macos-x64.zip"
    sha256 "116cb5b0ee1e9c006d9a1c72cce4bb04cdce0b58d00e6864c2c9ef7d207d3b4a"
  end

  def install
    bin.install "beeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beeper --version")
  end
end
