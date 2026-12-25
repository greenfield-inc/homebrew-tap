cask "grain" do
  arch arm: "arm64", intel: "x64"

  version "0.4.9"
  sha256 arm:   "f1c43cdf2bb1534eef59464e1f095d032a2390ee52c54ce26f78d1d929fb54eb",
         intel: "8b5dc235786fdc862381f17d8d0b85b33a5d3b83af1674e21cfedb2dfaad17cb"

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
