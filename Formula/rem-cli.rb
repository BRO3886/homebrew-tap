class RemCli < Formula
  desc "Blazing fast CLI for macOS Reminders — sub-200ms reads and writes via EventKit"
  homepage "https://github.com/BRO3886/rem"
  version "0.13.1"
  license "MIT"

  depends_on :macos
  conflicts_with "rem", because: "both install a \`rem\` binary"

  on_arm do
    url "https://github.com/BRO3886/rem/releases/download/v0.13.1/rem-darwin-arm64.tar.gz"
    sha256 "2d40f7eb447fb18a659bc2b14d906f5d458f3b8c768c895fbc89d6d11f206963"
  end

  on_intel do
    url "https://github.com/BRO3886/rem/releases/download/v0.13.1/rem-darwin-amd64.tar.gz"
    sha256 "cdd6efd69ad843ea6e611e1dfff163ab6b69d35579b12749060a21987688e2a5"
  end

  def install
    bin.install "rem"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/rem version")
  end
end
