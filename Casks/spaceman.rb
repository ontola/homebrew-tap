cask "spaceman" do
  version "0.4.2"
  sha256 "d85a2880f9bf88f0fcf9cf6721a64349e6d38a77ac0de2e2c4e457139da3ce8e"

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
