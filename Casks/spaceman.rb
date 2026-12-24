cask "spaceman" do
  version "0.6.0"
  sha256 "e81cf2e7c8746aa0251fac8d030856f75eb332f929e470cd47a62b671e3d5a9c"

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
