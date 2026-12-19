cask "edadesk" do
  version "1.1.4"
  sha256 "891ef1a12e0fee9dd80165a758825e37c20c513845c02e738c527eec4aa654ec"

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
