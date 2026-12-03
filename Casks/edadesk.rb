cask "edadesk" do
  version "0.2.6"
  sha256 "5b6cba7eaa1d379fc8c4ca5c99ffe7bc154bbd50bc878b9e3436980f8c6c2be7"

  url "https://devops-public-1251949819.cos.ap-shanghai.myqcloud.com/public/edadesk-#{version}/edadesk-#{version}-darwin-arm64.dmg",
      verified: "devops-public-1251949819.cos.ap-shanghai.myqcloud.com/public/"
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

