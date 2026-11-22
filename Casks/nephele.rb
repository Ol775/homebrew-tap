cask "nephele" do
  version "0.1.3"
  sha256 "7f16813ea06248b368487c1ec75ed491c84209b78efb416c18c28cd12062cb82"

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
