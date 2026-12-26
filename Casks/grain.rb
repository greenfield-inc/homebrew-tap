cask "grain" do
  arch arm: "arm64", intel: "x64"

  version "0.4.10"
  sha256 arm:   "b5c584f25b01feb2894cb0ade18a2c31bcc580e4595dc0bafda8e766d5461d08",
         intel: "2d6ed54ceda6ded740992ebde6309472bfb63ac88973656745d769a16de4244a"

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
