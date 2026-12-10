cask "warpforge" do
  version "0.37.1"

  on_macos do
    on_arm do
      sha256 "f6d1a3f1426e4ac45d37bd6097dbe0edfd28cb87245b52d8a18785de441170f5"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "31bb0b9937c61dfd39fa1bdc38e080fccb73cff97ec5c415828e016460a50807"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "64969a2d77c39a6fbe01de107561ea8d7ad33b94087d5122e64492b8cb5d803c"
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
