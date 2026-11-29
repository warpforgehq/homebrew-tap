cask "warpforge" do
  version "0.34.0"

  on_macos do
    on_arm do
      sha256 "b005a2cf36850653c117a40b4900fff19817372fec35145a8bd0bf6cb288d544"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "06e16a9245bb464bdc2e5d6aa21da9997b5e69018fbd2e72198d5e2d1b229283"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "075189be67f2e62b27e9facf3f585ce4b16935d689fc41c318e417dabde46a2c"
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
