cask "warpforge" do
  version "0.34.1"

  on_macos do
    on_arm do
      sha256 "bc7a3d682c77a5fbd7caf558bec2c1691bf2209fc90bba815906fb49577e9ec3"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "07fdc62ec05a590ea1914edf554268d2d545fd268f13f2e425d2e905fc718d55"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "48a8b037c42c60a3b97a976a738cf1aa7e22ca2658c0f31bdbb113ff4f6554a3"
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
