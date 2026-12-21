class Cli < Formula
  desc "Beeper CLI"
  homepage "https://developers.beeper.com/desktop-api/"
  license "MIT"
  version "0.6.9"

  on_arm do
    url "https://github.com/beeper/cli/releases/download/v0.6.9/beeper-cli-0.6.9-macos-arm64.zip"
    sha256 "3724d6caeb09e0cc350155ebea7849b9c743b452e5289aefe7e68c485e6bb10f"
  end

  on_intel do
    url "https://github.com/beeper/cli/releases/download/v0.6.9/beeper-cli-0.6.9-macos-x64.zip"
    sha256 "d9324f80290a986fced4a15f10e64a11b51d3c565d3a93ce0c614ae0f3005cf0"
  end

  def install
    bin.install "beeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beeper --version")
  end
end
