cask "spaceman" do
  version "0.4.0"
  sha256 "1eb94a6424ff4b610ac539b4fba39f7edb508365387564637310b2ac354a1c1f"

  url "https://github.com/ontola/spaceman/releases/download/v#{version}/SpaceMan-macOS.dmg"
  name "SpaceMan"
  desc "Disk space analyzer and cleaner"
  homepage "https://ontola.github.io/spaceman/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # SpaceMan updates itself, so `brew upgrade` leaves it alone (unless
  # --greedy) instead of fighting the in-app updater.
  auto_updates true

  depends_on macos: ">= :monterey"

  app "SpaceMan.app"

  zap trash: [
    "~/Library/Application Support/io.ontola.spaceman",
    "~/Library/Caches/io.ontola.spaceman",
    "~/Library/Preferences/io.ontola.spaceman.plist",
    "~/Library/Saved Application State/io.ontola.spaceman.savedState",
  ]
end
