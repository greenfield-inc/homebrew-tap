cask "pane" do
  arch arm: "arm64", intel: "x64"

  version "2.4.288"
  sha256 arm:   "eddb387b46b00302d56cef57f6a8818c472c48830b33ab3a6df0b73e9ceb27a5",
         intel: "283253e74fdbfe0c7f2b241eaa228749b1fe20dd37a1e5699cf3075714925729"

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
