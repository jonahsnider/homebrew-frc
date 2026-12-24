class CorvusAT2027 < Formula
  desc "Generate mechanisms for CTR Electronics devices"
  homepage "https://docs.ctr-electronics.com/cli-tools"
  url "https://redist.ctr-electronics.com/tools/corvus/27.0.0/corvus-27.0.0-macosuniversal"
  sha256 "3b778572257a249de40046a9ec8492ded8a46c4cef81ea81be157336c99fbd13"

  livecheck do
    url "https://redist.ctr-electronics.com/index.json"
    strategy :json do |json|
      channels = json["ChannelCompliancy"]&.select { |t| t["Name"]&.start_with?("2027") }&.map { |t| t["Compliancy"] }
      json["Tools"]&.find { |t| t["Name"] == "corvus" }&.dig("Items")&.filter_map do |item|
        next unless channels&.include?(item["Compliancy"])
        next unless %w[macosuniversal linuxx86-64 linuxarm64].all? { |platform| item["Urls"]&.key?(platform) }

        item["Version"]
      end
    end
  end

  keg_only :versioned_formula

  on_linux do
    on_intel do
      url "https://redist.ctr-electronics.com/tools/corvus/27.0.0/corvus-27.0.0-linuxx86-64?version=27.0.0"
      sha256 "79e311bcdab631d2f5692bb00054a7a2c48e6d8ebe7352524b9bfb3267b1316d"
    end

    on_arm do
      url "https://redist.ctr-electronics.com/tools/corvus/27.0.0/corvus-27.0.0-linuxarm64?version=27.0.0"
      sha256 "01b8955f4a77013109672bfaefc1f06b8ffbf6e31ce4e434b7e02d70a21e70df"
    end
  end

  def install
    if OS.mac?
      bin.install "corvus-#{version}-macosuniversal" => "corvus"
    elsif Hardware::CPU.intel?
      bin.install "corvus-#{version}-linuxx86-64" => "corvus"
    elsif Hardware::CPU.arm?
      bin.install "corvus-#{version}-linuxarm64" => "corvus"
    end
  end

  test do
    assert_predicate bin/"corvus", :executable?
  end
end
