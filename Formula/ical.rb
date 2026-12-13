class Ical < Formula
  desc "Fast, native macOS Calendar CLI built on go-eventkit"
  homepage "https://github.com/BRO3886/ical"
  version "0.14.1"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/BRO3886/ical/releases/download/v0.14.1/ical-darwin-arm64.tar.gz"
    sha256 "d399c6ced5dd76cb5f27d1e4c54ef29275813928bc701554e02465213a33235b"
  end

  on_intel do
    url "https://github.com/BRO3886/ical/releases/download/v0.14.1/ical-darwin-amd64.tar.gz"
    sha256 "a8c8f9a971fab8ab4d9efa1502a5b17d80b2497b6a5d625e1de25be7313387d4"
  end

  def install
    bin.install "ical"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/ical version")
  end
end
