cask "douyin-streamingtool" do
  version "10.0.5"
  sha256 :no_check

  url "https://streamingtool.douyin.com/api/invoke/download-mac?arch=universal&isAutoUpdate=1"
  name "Douyin Webcast Mate"
  name "抖音直播伴侣"
  desc "Live streaming tool for Douyin"
  homepage "https://streamingtool.douyin.com/"

  livecheck do
    url "https://tron.jiyunhudong.com/api/sdk/check_update2?pid=7637411201357453594&buildId=0&biz_branch=latest&biz_deviceId=0&uid=0&biz_version=0.0.0"
    strategy :json do |json|
      json.dig("data", "manifest", "darwin", "version")
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Douyin Webcast Mate.app"

  zap trash: [
        "/Users/Shared/com.bytedance.webcastmate.mac",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.bytedance.webcastmate.mac.*",
        "~/Library/Caches/com.bytedance.webcastmate.mac",
        "~/Library/HTTPStorages/com.bytedance.webcastmate.mac",
        "~/Library/Preferences/com.bytedance.webcastmate.mac.plist",
        "~/Library/Saved Application State/com.bytedance.webcastmate.mac.savedState",
      ],
      rmdir: "~/Library/Application Support/Douyin Webcast Mate"
end
