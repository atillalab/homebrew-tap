class SumoCli < Formula
  desc "Go CLI for upcoming sumo match schedules"
  homepage "https://github.com/atillalab/sumo-cli"
  url "https://github.com/atillalab/sumo-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "279b53f24c12b6ec0f6b5a2837b56270f731995d18e3f9d08d46269942fde22f"
  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.Version=v#{version}"
    system "go", "build", *std_go_args(output: bin/"sumo-cli", ldflags: ldflags), "./cmd/sumo-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sumo-cli --version")
    assert_match "Makuuchi", shell_output("#{bin}/sumo-cli --help")
  end
end
