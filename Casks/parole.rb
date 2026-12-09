cask "parole" do
  version "0.3.0"
  sha256 "3f85f5d2ad49a10956fadf5f5520f725d15c2e2e8ea577d21063da60340531f3"

  url "https://parole.sh/download/Parole-macOS-arm64.dmg"
  name "Parole"
  desc "Menu bar app that keeps real API keys away from AI coding agents"
  homepage "https://parole.sh/"

  livecheck do
    skip "Unversioned download URL"
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Parole.app"

  uninstall quit: "sh.parole.mac"

  zap trash: "~/Library/Preferences/sh.parole.mac.plist"

  caveats <<~EOS
    Parole for Mac is free for 48 hours, then needs a licence from https://parole.sh.
    The open-source CLI is a separate formula: brew install singularityguild/tap/parole
  EOS
end
