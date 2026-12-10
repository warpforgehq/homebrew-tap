cask "warpforge" do
  version "0.37.0"

  on_macos do
    on_arm do
      sha256 "ebb3f8358ef4f6d24a2656ad4e33e7e985c7ee886dd9b0d2f85d6f6948ea205a"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "335a506fc6a80e0f4f432be078c5ebe31d89138cf2136922ce05d87dd9351f75"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "da239a229754c03b99ee8d7629189af3ec2feeaf28e83d9515f14b32da07537a"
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
