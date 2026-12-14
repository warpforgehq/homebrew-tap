cask "warpforge" do
  version "0.37.2"

  on_macos do
    on_arm do
      sha256 "34a01a7dfc703ac9492e9560bf07450d2ebb11f57042a01dc67c805194ca0a7e"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "cc94a4104524211b01e8b82d92d2b5f462dec55ce378c940c1ef41a8228ab3d3"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "7ecfb7f2acb04b59e14d2546b27fe283b9385fdb41039f557d03e3462269a902"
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
