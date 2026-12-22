cask "spaceman" do
  version "0.4.1"
  sha256 "9b3af0371a775007f18fedd903ab69f4592b5497ba3bb5ecd7c3e3be09d95d6f"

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
