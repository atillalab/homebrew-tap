class SumoCli < Formula
  desc "Sumo schedules and watched-day tracking"
  homepage "https://github.com/atillalab/sumo-cli"
  url "https://github.com/atillalab/sumo-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "bd3c5bc085e82c64cb67bc0566c1a923f5b3c437f5d64f8cce6dc14043684f7d"
  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.Version=v#{version}"
    system "go", "build", *std_go_args(output: bin/"sumo-cli", ldflags: ldflags), "./cmd/sumo-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sumo-cli --version")
    assert_match "Makuuchi", shell_output("#{bin}/sumo-cli --help")

    ENV["SUMO_DATA_DIR"] = (testpath/"state").to_s
    basho = "sandbox:2026-09-28"
    sandbox = JSON.parse(shell_output("#{bin}/sumo-cli sandbox --start-date 2026-09-28 --json"))
    assert_equal basho, sandbox.fetch("basho").fetch("date")

    marked = JSON.parse(shell_output("#{bin}/sumo-cli progress mark --basho #{basho} --day 3 --json"))
    assert_equal true, marked.fetch("checkedDays").fetch("3")
    shown = JSON.parse(shell_output("#{bin}/sumo-cli progress show --basho #{basho} --json"))
    assert_equal marked.fetch("checkedDays"), shown.fetch("checkedDays")
    assert_match "İzlenen günler", shell_output("#{bin}/sumo-cli progress show --basho #{basho}")

    unmarked = JSON.parse(shell_output("#{bin}/sumo-cli progress unmark --basho #{basho} --day 3 --json"))
    assert_empty unmarked.fetch("checkedDays")
    shell_output("#{bin}/sumo-cli progress mark --basho #{basho} --day 4 --json")
    reset = JSON.parse(shell_output("#{bin}/sumo-cli progress reset --sandbox-all --json"))
    assert_equal "sandbox", reset.fetch("reset")
    cleared = JSON.parse(shell_output("#{bin}/sumo-cli progress show --basho #{basho} --json"))
    assert_empty cleared.fetch("checkedDays")
  end
end
