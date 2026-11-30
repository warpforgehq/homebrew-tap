cask "warpforge" do
  version "0.35.2"

  on_macos do
    on_arm do
      sha256 "538203df30f8a7e1aff8c59307904369e9c10b174cbf7750a3033a7102652547"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "1c8d1e893b306f5c12b8ff550278716db6726dbd302da714da39f03e11ca0833"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "8add2bc00aaf40b933e9e45909815ca9b8139a1087afad0d2583c3f1326caea3"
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
