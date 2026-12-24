cask "soos" do
  version "1.1.3"
  sha256 "5543e9845d37e98eeb0d2654ca30bf0c98f9e7e50efae506bd05f9b3799c5099"

  url "https://github.com/quan-ah/soos/releases/download/v#{version}/Soos.dmg"
  name "Soos"
  desc "Calculator you type into like a notepad"
  homepage "https://github.com/quan-ah/soos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Soos.app"
  binary "#{appdir}/Soos.app/Contents/MacOS/soos-cli"

  # Soos isn't signed yet; this is the xattr step its README has you run.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Soos.app"]
  end

  zap trash: "~/Library/Application Support/Soos"
end
