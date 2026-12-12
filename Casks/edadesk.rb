cask "edadesk" do
  version "1.1.0"
  sha256 "627301fe0d487410832fd860854a2b6ba8181757aa8b19671f7270e57c3f6972"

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
