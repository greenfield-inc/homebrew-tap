cask "grain" do
  arch arm: "arm64", intel: "x64"

  version "0.4.4"
  sha256 arm:   "0586894e52b27bc72e733a2ac8aad1f7af8ddc2c484e7aa8913d47ead231adb6",
         intel: "566bd468c22d9582160415d39eac8ecbf55cebdf47312943df0d9eb5ba04dfb0"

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
