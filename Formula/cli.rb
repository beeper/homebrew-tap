class Cli < Formula
  desc "Beeper CLI"
  homepage "https://developers.beeper.com/desktop-api/"
  license "MIT"
  version "0.6.7"

  on_arm do
    url "https://github.com/beeper/cli/releases/download/v0.6.7/beeper-cli-0.6.7-macos-arm64.zip"
    sha256 "6aa621f75cc547e381a9f34a42bd618a934834bf0ce86de45d629fba8e23b111"
  end

  on_intel do
    url "https://github.com/beeper/cli/releases/download/v0.6.7/beeper-cli-0.6.7-macos-x64.zip"
    sha256 "f2084196e408683398d3b3fa1d57a1d0a7b3dbde65fd63588e23375ba1394224"
  end

  def install
    bin.install "beeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beeper --version")
  end
end
