cask "rev-hardware-client" do
  arch arm: "aarch64", intel: "amd64"

  version "1.6.1"
  sha256 arm:   "b1e9b39da613ff4edfcbcd04ca3ebf7f253c1c652521e35bd9a85087008f7f0c",
         intel: "d2378eaff0cb8631628fbcf63623aa6354f3fc9ea48b8ddbfe77ba92de9d508f"

  url "https://rhc2.revrobotics.com/download/rev-hardware-client-#{version}-mac-#{arch}.zip"
  name "REV Hardware Client 2"
  desc "Configuration and firmware update utility for REV Robotics hardware"
  homepage "https://revrobotics.com/"

  livecheck do
    url "https://rhc2.revrobotics.com/download/appcast-#{arch}.rss"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "REV Hardware Client 2.app"

  zap trash: "~/Library/Application Support/REV Robotics REV Hardware Client 2"
end
