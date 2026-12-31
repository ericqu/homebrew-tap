class Bring < Formula
  desc "Pull recent files and folders to where you are"
  homepage "https://ericqu.github.io/bring_it_here/"
  url "https://github.com/ericqu/bring_it_here/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ddbea6c7fd867b4ff8ce6b5608c5881ba9162e26cb09e21b7fb540e9319b93c0"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bring --version")
    assert_match "MIT License", shell_output("#{bin}/bring --licenses")
  end
end
