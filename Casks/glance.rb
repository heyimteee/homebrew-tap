# typed: false
# frozen_string_literal: true

cask "glance" do
  version "1.3.6"
  sha256 "cdb6caedd37585186965721090656ca1d9aa052c604d098fe3669ae9cf68364f"

  url "https://github.com/heyimteee/glance/releases/download/v#{version}/Glance-v#{version}-arm64.dmg",
      verified: "github.com/heyimteee/glance/"
  name "Glance"
  desc "Lightweight notch app for now playing, calendar, a file shelf and AirDrop"
  homepage "https://heyimteee.github.io/glance/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Glance.app"

  zap trash: [
    "~/Library/Application Support/Glance",
    "~/Library/Caches/com.heyimteee.glance",
    "~/Library/HTTPStorages/com.heyimteee.glance",
    "~/Library/Preferences/com.heyimteee.glance.plist",
    "~/Library/Saved Application State/com.heyimteee.glance.savedState",
  ]
end
