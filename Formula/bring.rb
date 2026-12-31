class Bring < Formula
  desc "Collect recent files from across your Mac into one folder"
  homepage "https://ericqu.github.io/bring_it_here/"
  url "https://github.com/ericqu/bring_it_here/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "56f5584c1accb3c27007463c98b07768e160b76a8e8dad0a3ef7c7c0bd7879b4"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/ericqu/tap"
    manifest_sha256 "c7eb7699c72a4b86c9dc6e076732e32eaa7a9dccda725f97121653b93395b0aa"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "b97e4d1e38330c7a7d1dead071d6ea4b20fdbb29fc53395e1ab72e13299aef47"
  end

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
