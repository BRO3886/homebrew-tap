class Ical < Formula
  desc "Fast, native macOS Calendar CLI built on go-eventkit"
  homepage "https://github.com/BRO3886/ical"
  version "0.14.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/BRO3886/ical/releases/download/v0.14.0/ical-darwin-arm64.tar.gz"
    sha256 "da6b93fa04fdc8c67128270ccdf23773450d21343a9f18aa475e8c6cd86043c2"
  end

  on_intel do
    url "https://github.com/BRO3886/ical/releases/download/v0.14.0/ical-darwin-amd64.tar.gz"
    sha256 "d9582cc6958abbe5d105febb8bdbb792a6e25443a76cdcdbad701d290a800b75"
  end

  def install
    bin.install "ical"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/ical version")
  end
end
