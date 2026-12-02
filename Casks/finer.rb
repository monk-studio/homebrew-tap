cask "finer" do
  version "1.58.0"
  sha256 "a31d0adee40bb43547ebf079fc21ee8bc2b271ab2868ccb224bec95800b13b9e"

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
