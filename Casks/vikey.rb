cask "vikey" do
  version "0.1.0"
  sha256 "d16fa64146f1544735a41df525755ab35980557add5357b4bcb81737a88c38d2"

  url "https://github.com/vnntsu/vikey/releases/download/v#{version}/ViKey-#{version}.zip"
  name "ViKey"
  desc "Vietnamese keyboard in the menu bar"
  homepage "https://github.com/vnntsu/vikey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ViKey.app"

  uninstall quit: "dev.vnntsu.vikey"

  zap trash: "~/Library/Preferences/dev.vnntsu.vikey.plist"

  caveats do
    puts <<~EOS
      ViKey is not notarized. macOS blocks the first launch.
      To allow it, open the app once, then click Open Anyway in:
        System Settings → Privacy & Security
      Or remove the quarantine attribute:
        xattr -dr com.apple.quarantine #{appdir}/ViKey.app
    EOS
    unsigned_accessibility
  end
end
