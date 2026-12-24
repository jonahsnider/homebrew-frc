class OwletAT2027 < Formula
  desc "Convert CTR Electronics hoot (.hoot) files into other logging file formats"
  homepage "https://docs.ctr-electronics.com/cli-tools"
  url "https://redist.ctr-electronics.com/tools/owlet/27.0.0/owlet-27.0.0-macosuniversal"
  sha256 "29b74b8fef46e7a2a0cd6445a129b8e6c9e69ebcb3d830c23e1eed9a99a180b1"

  livecheck do
    url "https://redist.ctr-electronics.com/index.json"
    strategy :json do |json|
      channels = json["ChannelCompliancy"]&.select { |t| t["Name"]&.start_with?("2027") }&.map { |t| t["Compliancy"] }
      json["Tools"]&.find { |t| t["Name"] == "owlet" }&.dig("Items")&.filter_map do |item|
        next unless channels&.include?(item["Compliancy"])
        next unless %w[macosuniversal linuxx86-64 linuxarm64].all? { |platform| item["Urls"]&.key?(platform) }

        item["Version"]
      end
    end
  end

  keg_only :versioned_formula

  on_linux do
    on_intel do
      url "https://redist.ctr-electronics.com/tools/owlet/27.0.0/owlet-27.0.0-linuxx86-64?version=27.0.0"
      sha256 "32ab553381b5229d9fbc13365dadb3a367ad51aac8702dd07b69570fbb947a15"
    end

    on_arm do
      url "https://redist.ctr-electronics.com/tools/owlet/27.0.0/owlet-27.0.0-linuxarm64?version=27.0.0"
      sha256 "5657f96d708dfe8c9ad32d652a9ffc3ac3e247ec64487e4ffc40a4eb64a4e11e"
    end
  end

  def install
    if OS.mac?
      bin.install "owlet-#{version}-macosuniversal" => "owlet"
    elsif Hardware::CPU.intel?
      bin.install "owlet-#{version}-linuxx86-64" => "owlet"
    elsif Hardware::CPU.arm?
      bin.install "owlet-#{version}-linuxarm64" => "owlet"
    end
  end

  test do
    assert_predicate bin/"owlet", :executable?
  end
end
