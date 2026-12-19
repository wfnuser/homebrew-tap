cask "cowiki" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "7aead7f27e2bda31473f7e4b41238cd15c17f287ce4f7950800c2b9df05b1815",
         intel: "8e7fd5436c87409886c39cd4ef15c47fb487b3a7f70d95433c400c12c390b98a"

  url "https://github.com/wfnuser/cowiki/releases/download/desktop-v#{version}/CoWiki_#{version}_#{arch}.dmg"
  name "CoWiki"
  desc "Local-first AI-native knowledge base and agent collaboration workspace"
  homepage "https://github.com/wfnuser/cowiki"

  livecheck do
    url :url
    regex(/^desktop-v?(\d+(?:\.\d+)+)$/i)
  end

  app "CoWiki.app"

  zap trash: [
    "~/Library/Application Support/app.cowiki.desktop",
    "~/Library/Caches/app.cowiki.desktop",
    "~/Library/Preferences/app.cowiki.desktop.plist",
    "~/Library/Saved Application State/app.cowiki.desktop.savedState",
  ]

  caveats <<~EOS
    CoWiki Desktop is currently unsigned and unnotarized.
    If macOS Gatekeeper blocks first launch, allow it in:
      System Settings → Privacy & Security → Open Anyway
    Or clear the quarantine attribute manually:
      xattr -dr com.apple.quarantine "/Applications/CoWiki.app"
  EOS
end
