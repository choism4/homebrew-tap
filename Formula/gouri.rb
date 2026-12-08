class Gouri < Formula
  desc "Standalone Pure Go (Zero-Cgo) desktop runtime — 100x lighter than Rust Tauri"
  homepage "https://github.com/choism4/gouri"
  url "https://github.com/choism4/gouri/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "f6b9ced3a1cf68dc4667bc145842a7ab3cd908bc57c8f0c09d9dc01c03c84594"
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
