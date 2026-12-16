cask "grain" do
  arch arm: "arm64", intel: "x64"

  version "0.4.7"
  sha256 arm:   "e4b3c262f2e6b39ac6e65169bcfd190bc6f2689382987f16f8d6bc7d51fd71f8",
         intel: "1f83d4e3661663f5324635b1a01afa56e1b88085e931a99ec62778e82c0be981"

  url "https://updates.rungrain.com/grain/darwin/#{arch}/Grain-darwin-#{arch}-#{version}.zip"
  name "Grain"
  desc "Desktop workspace for building with AI agents"
  homepage "https://rungrain.com/"

  livecheck do
    url "https://updates.rungrain.com/grain/darwin/#{arch}/RELEASES.json"
    strategy :json do |json|
      json["currentRelease"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Grain.app"
  binary "#{appdir}/Grain.app/Contents/Resources/cli/bin/grain"
end
