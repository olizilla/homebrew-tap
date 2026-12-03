class Ods < Formula
  desc "Fetch, query, cite and reproduce NHS ODS data as verifiable Parquet"
  homepage "https://ods.fyi"
  url "https://github.com/olizilla/ods/archive/refs/tags/v0.2.5.tar.gz"
  sha256 "b83ed615e1b12e895750a923ed7eeefc636e926849b9743acb1be80e420addc6"
  license "MIT"
  head "https://github.com/olizilla/ods.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/olizilla/tap"
    manifest_sha256 "a424dd33aa2d5caef10f4b748c55258157d3d7bd036b01703f7033595d7bc528"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "29b833112f376143f9df399676a365c659fb58443d0db48b20dce4f8d4c96801"
    sha256 cellar: :any,                 x86_64_linux:  "55b087580ddd1b0ecb1c2fe17c6ed28cf3373bea20e4507ecb0fea5aa923df5f"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ods --version")
  end
end
