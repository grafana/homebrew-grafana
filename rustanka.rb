class Rustanka < Formula
  desc "Rust implementation of Grafana Tanka"
  homepage "https://github.com/grafana/rustanka"
  version "0.4.0"
  license "MIT"

  on_arm do
    url "https://github.com/grafana/rustanka/releases/download/v0.4.0/rustanka-darwin-arm64"
    sha256 "0faea8aae9bbf925ea56983171f08110839d4b07ab411997343c0b172cf298ac"
  end
  on_intel do
    url "https://github.com/grafana/rustanka/releases/download/v0.4.0/rustanka-darwin-amd64"
    sha256 "32f64ac4e81c3fcc5ad29df928faa2860161725499c66064c95ef5a7a00801c3"
  end

  depends_on :macos

  conflicts_with "rtk", because: "both install an rtk executable"

  def install
    bin.install File.basename(stable.url) => "rtk"
    (bin/"rtk").chmod(0555)
  end

  test do
    system "#{bin}/rtk", "--version"
  end
end
