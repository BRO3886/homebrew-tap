class RemCli < Formula
  desc "Blazing fast CLI for macOS Reminders — sub-200ms reads and writes via EventKit"
  homepage "https://github.com/BRO3886/rem"
  version "0.13.0"
  license "MIT"

  depends_on :macos
  conflicts_with "rem", because: "both install a \`rem\` binary"

  on_arm do
    url "https://github.com/BRO3886/rem/releases/download/v0.13.0/rem-darwin-arm64.tar.gz"
    sha256 "aa865e12648d77212d4b014279ca1850fba96dbb07baa8e18af1377f80d8576e"
  end

  on_intel do
    url "https://github.com/BRO3886/rem/releases/download/v0.13.0/rem-darwin-amd64.tar.gz"
    sha256 "5bc71078b3963b61740fd01ecf5000e5a7af5b2edd57a416c7a028821c3ca342"
  end

  def install
    bin.install "rem"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/rem version")
  end
end
