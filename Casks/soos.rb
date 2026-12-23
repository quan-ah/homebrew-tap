cask "soos" do
  version "1.1.2"
  sha256 "f8b9886482dce17cd08325c64e9a8fe224c9335806d5a0a04d61a32aff956e4c"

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
