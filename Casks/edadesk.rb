cask "edadesk" do
  version "0.2.8"
  sha256 "a9e6346a98fb3cbae5cc7370de12f40b6d1d28343fc429eb8e4bdb1d1edd352c"

  url "https://github.com/zhoushoujianwork/edadesk-release/releases/download/v#{version}/edadesk-#{version}-darwin-arm64.dmg",
      verified: "github.com/zhoushoujianwork/edadesk-release/"
  name "EdaDesk"
  desc "AI workbench for the EasyEDA Pro PCB editor"
  homepage "https://eda.daboluo.cc/"

  livecheck do
    url "https://eda.daboluo.cc/releases/desktop/stable/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "edadesk.app"

  zap trash: [
    "~/Library/Application Support/edadesk",
    "~/Library/Preferences/com.edadesk.desktop.plist",
    "~/Library/Saved Application State/com.edadesk.desktop.savedState",
  ]

  caveats <<~EOS
    EdaDesk is not notarized by Apple yet. If macOS blocks the first launch,
    open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
