class Gouri < Formula
  desc "Standalone Pure Go (Zero-Cgo) desktop runtime — 100x lighter than Rust Tauri"
  homepage "https://github.com/choism4/gouri"
  url "https://github.com/choism4/gouri/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "983ac8774b51011561fa3300098ac6093cf310433a0fba39b85bf1274fe396b1"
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
