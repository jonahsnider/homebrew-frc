class Corvus < Formula
  desc "Generate mechanisms for CTR Electronics devices"
  homepage "https://docs.ctr-electronics.com/cli-tools"
  url "https://redist.ctr-electronics.com/tools/corvus/26.50.0/corvus-26.50.0-macosuniversal"
  sha256 "901b3bfd046b3319889b30f1c399e6f6b16feb0350b98d9969970b9b26debc55"
  revision 1
  version_scheme 2

  livecheck do
    url "https://redist.ctr-electronics.com/index.json"
    strategy :json do |json|
      channel = json["ChannelCompliancy"]&.find { |t| t["Name"] == json["LatestChannel"] }&.dig("Compliancy")
      json["Tools"]&.find { |t| t["Name"] == "corvus" }&.dig("Items")&.filter_map do |item|
        next if item["Compliancy"] != channel
        next unless %w[macosuniversal linuxx86-64 linuxarm64].all? { |platform| item["Urls"]&.key?(platform) }

        version = item["Version"]
        next if version&.match?(/alpha|beta/i)

        version
      end
    end
  end

  on_linux do
    on_intel do
      url "https://redist.ctr-electronics.com/tools/corvus/26.50.0/corvus-26.50.0-linuxx86-64?version=26.50.0"
      sha256 "bfac8385d179b836f08df1a5e69bebffcad0ac15ad91fcd4e6097b6727e75f48"
    end

    on_arm do
      url "https://redist.ctr-electronics.com/tools/corvus/26.50.0/corvus-26.50.0-linuxarm64?version=26.50.0"
      sha256 "16f0cf7d720047c75366b781dbddaa44a09093a48ee7c6a84eda7ec96e541657"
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
