cask "warpforge" do
  version "0.35.3"

  on_macos do
    on_arm do
      sha256 "b37ecd6291d2960e52a84d9b7f22a2adf9ed3b08c00379e0875fa14fd5503b74"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_aarch64.dmg"
    end
    on_intel do
      sha256 "13f81ee1c79ab611c2a58e240f93a7f6452bda988e600b54ebc02048ab0ceb24"
      url "https://github.com/warpforgehq/warpforge/releases/download/v#{version}/Warpforge_#{version}_x64.dmg"
    end
  end
  on_linux do
    sha256 "167dc895280c1b2373bbf3924b7ea86ddf573066d768c7b4b59d4e8175d4402c"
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
