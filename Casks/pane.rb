cask "pane" do
  arch arm: "arm64", intel: "x64"

  version "2.4.283"
  sha256 arm:   "e7a5f9ec94ee5278eb9549f22fa6d1c3e8486348446a3465e46c85043163839f",
         intel: "752c7b73dac8a384d824fa4a7f76c770cb55cd3780c1079a1912e2169735bef6"

  url "https://github.com/greenfield-inc/Pane/releases/download/v#{version}/Pane-#{version}-macOS-#{arch}.dmg"
  name "Pane"
  desc "Run any coding agent in terminals, from desktop or phone"
  homepage "https://runpane.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Pane.app"

  zap trash: [
    "~/.pane",
    "~/Library/Application Support/Pane",
    "~/Library/Caches/com.dcouple.pane",
    "~/Library/Caches/com.dcouple.pane.ShipIt",
    "~/Library/Caches/pane-updater",
    "~/Library/HTTPStorages/com.dcouple.pane",
    "~/Library/Preferences/com.dcouple.pane.plist",
    "~/Library/Saved Application State/com.dcouple.pane.savedState",
  ]
end
