class WebviewCli < Formula
  desc "Native macOS UIs for CLI AI agents"
  homepage "https://github.com/giannimassi/webview-cli"
  url "https://github.com/giannimassi/webview-cli/archive/v0.6.2.tar.gz"
  sha256 "5bf4f068dd0c15d579bd682bfb7843bedb1d8d698c166ff5d0e70555278e310c"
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
