cask "rev-hardware-client" do
  arch arm: "aarch64", intel: "amd64"

  version "1.6.0"
  sha256 arm:   "7802e0363f27bfda278d38017c5333f08a5db273a2ae3514d7cf71e5941f2e74",
         intel: "e0648f7ac498f56859b3378b9808a45a6337dd09ff08b25c39f36a2f0174954f"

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
