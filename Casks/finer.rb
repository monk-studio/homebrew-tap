cask "finer" do
  version "1.59.0"
  sha256 "07754cd877bcc9d9d9e981a5b94f835cb8faef612b110a1e3a68e714a191eae6"

  url "https://cdn.monk-studio.com/finer/downloads/Finer-#{version}.dmg"
  name "Finer"
  desc "Jellyfin music player"
  homepage "https://monk-studio.com/finer"

  livecheck do
    url "https://monk-studio.com/finer/release-notes"
    regex(%r{<h2[^>]*>v?(\d+(?:\.\d+)+)</h2>\s*<span[^>]*>\d{4}/}i)
  end

  depends_on macos: :tahoe

  app "Finer.app"

  uninstall quit: "com.monk-studio.jellyfin-music"

  zap trash: "~/Library/Containers/com.monk-studio.jellyfin-music"
end
