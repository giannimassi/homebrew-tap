class WebviewCli < Formula
  desc "Native macOS UIs for CLI AI agents"
  homepage "https://github.com/giannimassi/webview-cli"
  url "https://github.com/giannimassi/webview-cli/archive/v0.5.2.tar.gz"
  sha256 "b9429ca0a3de5f17fc0ca1b6eeb740787955d8aea8b21f3b3bc0e3dd36738168"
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
