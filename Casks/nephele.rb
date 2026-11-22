cask "nephele" do
  version "0.1.1"
  sha256 "9dc873c52dc7a9d1cb3b0248a59b24850cf69c41fb5f7c42249ff4361710e8cd"

  url "https://github.com/Ol775/nephele/releases/download/v#{version}/Nephele-#{version}.dmg"
  name "Nephele"
  desc "Native Mac app for managing a Cloudflare account"
  homepage "https://github.com/Ol775/nephele"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Nephele.app"

  # Ad-hoc signed (no paid Apple Developer ID): clear the quarantine flag to skip the Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Nephele.app"]
  end

  zap trash: [
    "~/Library/Caches/Nephele-updates",
    "~/Library/Preferences/io.github.ol775.nephele.plist",
    "~/Library/Saved Application State/io.github.ol775.nephele.savedState",
  ]
end
