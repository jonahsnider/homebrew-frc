class Owlet < Formula
  desc "Convert CTR Electronics hoot (.hoot) files into other logging file formats"
  homepage "https://docs.ctr-electronics.com/cli-tools"
  url "https://redist.ctr-electronics.com/tools/owlet/26.3.0/owlet-26.3.0-macosuniversal"
  sha256 "31f2237952c6783427cef11a41985057f2ab64ea30f4beda082bc9f3ae37b089"
  version_scheme 2

  livecheck do
    url "https://redist.ctr-electronics.com/index.json"
    strategy :json do |json|
      channel = json["ChannelCompliancy"]&.find { |t| t["Name"] == json["LatestChannel"] }&.dig("Compliancy")
      json["Tools"]&.find { |t| t["Name"] == "owlet" }&.dig("Items")&.filter_map do |item|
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
      url "https://redist.ctr-electronics.com/tools/owlet/26.3.0/owlet-26.3.0-linuxx86-64?version=26.3.0"
      sha256 "71fd0e9800375def86dc843b434434046793e3f25cf3a851c6b4c904a6a26461"
    end

    on_arm do
      url "https://redist.ctr-electronics.com/tools/owlet/26.3.0/owlet-26.3.0-linuxarm64?version=26.3.0"
      sha256 "a7ad445abcd043f8868791e660cbdbb4dd0e10e5be6cb52fa37d2f1280d20564"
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
