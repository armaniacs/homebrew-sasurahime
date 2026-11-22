class Sasurahime < Formula
  desc "macOS developer cache cleaner"
  homepage "https://github.com/armaniacs/sasurahime"
  url "https://github.com/armaniacs/sasurahime/archive/refs/tags/v0.4.10.tar.gz"
  sha256 "b4bf4377aad410fa92bdf237fb8aac8ef9cb23b5818ab1e091c67215d6262d1f"
  license "Apache-2.0"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"sasurahime", "--version"
  end
end
