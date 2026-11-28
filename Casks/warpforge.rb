cask "warpforge" do
  version "0.33.2"

  on_macos do
    on_arm do
      sha256 "14672fc2331416d9dd827c960112bb08de0a0592bb3edca7cb7af3c281619d6a"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "0d34cfcccfcdf7a29efae435b159109c29bbfb60ebb7157fe0130bdd3babae9f"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "db7afb6b40b675ad890a77206b05e00d90685fc95ca60cad22218ff5aa295d56"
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
