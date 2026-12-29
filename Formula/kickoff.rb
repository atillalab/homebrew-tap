class Kickoff < Formula
  desc "Football fixtures from multiple sources, queryable through a CLI and AI agents"
  homepage "https://github.com/atillalab/kickoff"
  url "https://github.com/atillalab/kickoff/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "10e2d2fb801e145f46136cab12312718c90cac900cbb10595102821e6456c9fb"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.Version=#{version}"
    system "go", "build", *std_go_args(output: bin/"kickoff", ldflags: ldflags), "./cmd/kickoff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kickoff --version")
    assert_match "super-lig", shell_output("#{bin}/kickoff leagues")
  end
end
