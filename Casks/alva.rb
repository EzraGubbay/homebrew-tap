cask "alva" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "7766d8d89836d8574e048c0a4140d88f3e8dfbc9a865f94fdbb3f197cf20ca85",
         intel: "2a78a1e18ba697def3dcc76b56434865b35e94a15d79b0bb1a57e535f2e20d4e"

  url "https://github.com/EzraGubbay/alva/releases/download/v#{version}/Alva_#{version}_#{arch}.dmg"
  name "Alva"
  desc "Lightweight Folio-themed Markdown viewer and editor"
  homepage "https://github.com/EzraGubbay/alva"

  depends_on macos: ">= :ventura"

  app "Alva.app"

  # Alva is signed ad hoc, not notarised: without this macOS refuses to open it after a download.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Alva.app"]
  end
end
