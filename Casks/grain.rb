cask "grain" do
  arch arm: "arm64", intel: "x64"

  version "0.4.5"
  sha256 arm:   "7be65715ea1dc62bd081651f09c8a4199d49729f273f98a87584fd94e09b0db8",
         intel: "d6312f5adfb45115b00cf7515a301d3c7b9785b231d4543fcac433d6d52720f2"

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
