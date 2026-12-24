class PhoenixDiagnosticServerAT2027 < Formula
  desc "Allow Phoenix Tuner to manage CTR Electronics devices"
  homepage "https://docs.ctr-electronics.com/cli-tools"
  url "https://redist.ctr-electronics.com/tools/PhoenixDiagnosticsProgram/27.0.0-beta-1/PhoenixDiagnosticsProgram-27.0.0-beta-1-linuxx86-64?version=27.0.0-beta-1"
  version "27.0.0-beta-1"
  sha256 "453916ba87ae1c9b94dbbf40cfc9ec3106b5854913f556721c42c44db99b154c"

  livecheck do
    url "https://redist.ctr-electronics.com/index.json"
    strategy :json do |json|
      channels = json["ChannelCompliancy"]&.select { |t| t["Name"]&.start_with?("2027") }&.map { |t| t["Compliancy"] }
      json["Tools"]&.find { |t| t["Name"] == "PhoenixDiagnosticsProgram" }&.dig("Items")&.filter_map do |item|
        next unless channels&.include?(item["Compliancy"])
        next unless %w[linuxx86-64 linuxarm64].all? { |platform| item["Urls"]&.key?(platform) }

        item["Version"]
      end
    end
  end

  keg_only :versioned_formula

  depends_on :linux

  on_linux do
    on_arm do
      url "https://redist.ctr-electronics.com/tools/PhoenixDiagnosticsProgram/27.0.0-beta-1/PhoenixDiagnosticsProgram-27.0.0-beta-1-linuxarm64?version=27.0.0-beta-1"
      sha256 "907c9664a60bd8c1c522d59436d8f0a3f6745f6df0bb7d140242028d10fcbea8"
    end
  end

  def install
    platform = Hardware::CPU.intel? ? "linuxx86-64" : "linuxarm64"
    bin.install "PhoenixDiagnosticsProgram-#{version}-#{platform}" => "phoenix-diagnostic-server"
  end

  test do
    assert_predicate bin/"phoenix-diagnostic-server", :executable?
  end
end
