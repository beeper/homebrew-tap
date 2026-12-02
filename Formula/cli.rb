class Cli < Formula
  desc "Beeper CLI"
  homepage "https://developers.beeper.com/desktop-api/"
  license "MIT"
  version "0.6.5"

  on_arm do
    url "https://github.com/beeper/cli/releases/download/v0.6.5/beeper-cli-0.6.5-macos-arm64.zip"
    sha256 "d710c81d2fdc7cedcac0cd9b219d147dcd9f8b705c7ad301d451db57da8924c5"
  end

  on_intel do
    url "https://github.com/beeper/cli/releases/download/v0.6.5/beeper-cli-0.6.5-macos-x64.zip"
    sha256 "4234eb8f1692a450e0bb5c9dcd66c0a60437934d02acf82b0207ecf6ba7f95c1"
  end

  def install
    bin.install "beeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beeper --version")
  end
end
