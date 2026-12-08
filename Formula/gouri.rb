class Gouri < Formula
  desc "Standalone Pure Go (Zero-Cgo) desktop runtime — 100x lighter than Rust Tauri"
  homepage "https://github.com/choism4/gouri"
  url "https://github.com/choism4/gouri/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "fabe603e22ed72df896dad77216de12dfc2562fecd44e36d149e827ba1067ef5"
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
