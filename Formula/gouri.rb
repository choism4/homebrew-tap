class Gouri < Formula
  desc "Standalone Pure Go (Zero-Cgo) desktop runtime — 100x lighter than Rust Tauri"
  homepage "https://github.com/choism4/gouri"
  url "https://github.com/choism4/gouri/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "26af175a0922e34cdf36b9e7717cd8947cd7e6447131c4cf7029234cf0d95a22"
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
