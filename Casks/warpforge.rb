cask "warpforge" do
  version "0.37.3"

  on_macos do
    on_arm do
      sha256 "a772cf56721b9459dfce1fdd66548bcdb9b62e8e4c25f39924e14b7940f4813e"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "918036b5c7dac520857360a277512cc913bb327eca94c40611784d64f27d3dc8"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "e12c1da8b97f115edc94490df42da6fef210438e5420dc85feaa1a85fc5639e1"
    url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_amd64.AppImage"
  end

  name "Warpforge"
  desc "Workspace orchestrator with embedded agent terminals"
  homepage "https://github.com/warpforgehq/warpforge"

  livecheck do
    url :stable
    strategy :github_latest
  end

  auto_updates true
  app "Warpforge.app" if OS.mac?
  binary "Warpforge_\#{version}_amd64.AppImage", target: "warpforge" if OS.linux?
end
