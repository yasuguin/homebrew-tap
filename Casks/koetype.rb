cask "koetype" do
  version "26.12.1.2"
  sha256 "0bf322a91be9c28ecd0e6cf6e8dbcc24bb4b2f281c63895d2ac1ea6b377eabeb"

  url "https://github.com/yasuguin/koetype/releases/download/v#{version}/KoeType_#{version.major_minor_patch}_universal.dmg"
  name "KoeType"
  desc "Free voice typing app / 声でタイピングする無料の音声入力アプリ"
  homepage "https://github.com/yasuguin/koetype"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "KoeType.app"

  # アプリは Apple の公証を受けていない（ad-hoc 署名だけ）。brew が付ける com.apple.quarantine が残ると
  # Gatekeeper が起動を拒否するので、/Applications へ移す前の staged path で外す。
  # --no-quarantine などで属性が無いと xattr は失敗するので、失敗しても install は止めない。
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "KoeType.app"],
        chdir:          ".",
        writable_paths: ["KoeType.app"],
        must_succeed:   false
  end

  zap trash: [
    "~/Library/Application Support/com.koetype.desktop",
    "~/Library/Caches/com.koetype.desktop",
    "~/Library/Preferences/com.koetype.desktop.plist",
    "~/Library/WebKit/com.koetype.desktop",
  ]

  caveats <<~EOS
    Support KoeType (optional): https://buymeacoffee.com/yasuguin
  EOS
end
