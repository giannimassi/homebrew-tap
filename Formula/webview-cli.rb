class WebviewCli < Formula
  desc "Native macOS UIs for CLI AI agents"
  homepage "https://github.com/giannimassi/webview-cli"
  url "https://github.com/giannimassi/webview-cli/archive/v0.6.11.tar.gz"
  sha256 "c30a5fa97f7ade3c5dc6c5567f7391e033dd0a7d8db1a46e3706a197b8b51c1a"
  license "MIT"
  head "https://github.com/giannimassi/webview-cli.git", branch: "main"

  depends_on :macos

  on_macos do
    depends_on macos: :monterey
    depends_on xcode: ["14.0", :build]
  end

  def install
    system "make", "build"
    bin.install "webview-cli"
  end

  test do
    output = shell_output("#{bin}/webview-cli --help 2>&1")
    assert_match "Usage:", output
  end
end
