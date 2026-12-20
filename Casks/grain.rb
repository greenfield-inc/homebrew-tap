cask "grain" do
  arch arm: "arm64", intel: "x64"

  version "0.4.8"
  sha256 arm:   "d95c23e3fd9f9998b661a772ca96e1408731b234157f203b0ef708e0e9634f03",
         intel: "c97b2e90daa1d166c519778129cea1040817b17e5bc94c4547f44f613d8ae076"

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
