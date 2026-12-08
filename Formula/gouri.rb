class Gouri < Formula
  desc "Standalone Pure Go (Zero-Cgo) desktop runtime — 100x lighter than Rust Tauri"
  homepage "https://github.com/choism4/gouri"
  url "https://github.com/choism4/gouri/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "d0b90d03357931f646bc0c4e1210591f737fe83989a696e63b5246d7f489e96b"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/gouri"
  end

  test do
    assert_match "gouri", shell_output("#{bin}/gouri version")
  end
end
