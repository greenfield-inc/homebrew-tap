cask "grain" do
  arch arm: "arm64", intel: "x64"

  version "0.4.6"
  sha256 arm:   "8ed4863e6ad2656f5296d46970d64efcfc09d9b78612600e0aa7675ec810d0f1",
         intel: "29c9b026ad084a6abecdace93b353da34c4d22b008a42d30fa970b5ed3b00f1c"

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
