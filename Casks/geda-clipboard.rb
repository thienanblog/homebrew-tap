cask "geda-clipboard" do
  version "0.18.0"
  sha256 "4fa92f503e9088c42345bd0579e2504929ffdf512290091e7ff23c13621153c0"

  url "https://github.com/thienanblog/geda-clipboard/releases/download/v#{version}/geda-clipboard-#{version}-macos-universal.zip"
  name "Copy That"
  name "Geda Clipboard"
  desc "Menu bar clipboard manager with copy and paste notifications"
  homepage "https://github.com/thienanblog/geda-clipboard"

  # The Sparkle feed the app itself polls, so Homebrew learns about a release
  # from the same place, at the same moment, as an already-installed copy.
  livecheck do
    url "https://thienanblog.github.io/geda-clipboard/appcast.xml"
    strategy :sparkle
  end

  # Sparkle updates the app in place. Without this, Homebrew would consider a
  # self-updated copy to be a broken install and reinstall the pinned version
  # over the top of it, quietly walking users backwards.
  auto_updates true
  # Ventura is macOS 13, the LSMinimumSystemVersion in the bundle. The bare
  # symbol is the minimum; Homebrew 6 deprecated the ">= :ventura" string form
  # that used to be needed to say so.
  depends_on macos: :ventura

  # The token stays geda-clipboard so existing installs keep upgrading; only
  # the bundle was renamed. Sparkle updates an install in place, so a copy
  # that updated itself can still carry the old file name.
  app "Copy That.app"

  # It has no window and no Dock tile, so a running copy would otherwise sit
  # there holding the old bundle open while the new one is written underneath.
  uninstall quit: "com.geda.clipboard"

  # The app is sandboxed, so its real data lives under Containers. The
  # Application Support path is what an unsandboxed build writes, and copies
  # built from source before the sandbox landed left one behind.
  zap trash: [
    "~/Library/Application Support/geda-clipboard",
    "~/Library/Caches/com.geda.clipboard",
    "~/Library/Containers/com.geda.clipboard",
    "~/Library/HTTPStorages/com.geda.clipboard",
    "~/Library/Preferences/com.geda.clipboard.plist",
    "~/Library/Saved Application State/com.geda.clipboard.savedState",
  ]
end
