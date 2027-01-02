cask "spaceman" do
  version "0.8.0"
  sha256 "055a5ba386f3f6c0c74a999e3ea7464ef31feb0e8b8612ece19f08b31e28c2a9"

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
