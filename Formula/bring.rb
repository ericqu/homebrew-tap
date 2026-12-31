class Bring < Formula
  desc "Collect recent files from across your Mac into one folder"
  homepage "https://ericqu.github.io/bring_it_here/"
  url "https://github.com/ericqu/bring_it_here/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "56f5584c1accb3c27007463c98b07768e160b76a8e8dad0a3ef7c7c0bd7879b4"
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
