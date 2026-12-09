cask "warpforge" do
  version "0.36.0"

  on_macos do
    on_arm do
      sha256 "1a3c9ae5087fbb9da144b1b3b3310ab55746ef397d14e45de46e5e8d40b3e90c"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "15eb080de4ed5ad6f9893348e73410504efb09626b842538ce7d91463d34d4ec"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "d1f603daf1694c29e19c489c8c9985a39b298b9d686ab5832f8c5118a6c674c4"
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
