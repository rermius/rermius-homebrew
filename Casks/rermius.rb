cask "rermius" do
  version "1.0.8"
  
  on_arm do
    sha256 :no_check
    
    url "https://github.com/rermius/rermius/releases/download/v#{version}/Rermius_#{version}_aarch64.dmg",
        verified: "github.com/rermius/rermius/"
  end
  on_intel do
    sha256 :no_check
    
    url "https://github.com/rermius/rermius/releases/download/v#{version}/Rermius_#{version}_x64.dmg",
        verified: "github.com/rermius/rermius/"
  end

  name "Rermius"
  desc "Modern SSH Terminal Manager"
  homepage "https://github.com/rermius/rermius"

  livecheck do
    url "https://github.com/rermius/rermius/releases/latest"
    regex(%r{href=.*?/tag/v?(\d+(?:\.\d+)+)["' >]}i)
    strategy :github_latest
  end

  app "Rermius.app"

  zap trash: [
    "~/Library/Application Support/rermius",
    "~/Library/Preferences/com.rermius.app.plist",
    "~/Library/Saved Application State/com.rermius.app.savedState",
  ]
end

