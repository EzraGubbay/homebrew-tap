cask "alva" do
    version "1.0.0"
    sha256 "PASTE_CHECKSUM_HERE"

    url "https://github.com/EzraGubbay/alva/releases/download/v#{version}/Alva-#{version}.dmg"
    name "Alva"
    desc "Lightweight Folio-themed Markdown Viewer and Editor"
    homepage "https://github.com/EzraGubbay/alva"

    app "Alva.app"

    postflight do
        system_command "/usr/bin/xattr",
		    args: ["-cr", "#{appdir}/Alva.app"]
    end
end
