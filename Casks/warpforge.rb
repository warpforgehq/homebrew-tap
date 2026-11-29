cask "warpforge" do
  version "0.35.0"

  on_macos do
    on_arm do
      sha256 "e7acd75f01bb7c8d5510866158e7b06d59e0a4a6debb74c4fccc5109f8994532"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "6154ffb9fb57a51c48c666d946d23229741c920339d2dacc4d05e9e10a6b9872"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "71bdd1572a1d8fbe3074e16fe734ee7469be5f2982ecd66d280bdfd70889f6a6"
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
