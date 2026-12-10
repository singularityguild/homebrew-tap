cask "parole" do
  version "0.4.0"
  sha256 "508766795d017cc52b98bcc1b293c248334fd52061f95b6b4b313d3150d7fd37"

  url "https://parole.sh/download/Parole-#{version}-macOS-arm64.dmg"
  name "Parole"
  desc "Menu bar app that keeps real API keys away from AI coding agents"
  homepage "https://parole.sh/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Parole.app"

  uninstall quit: "sh.parole.mac"

  zap trash: "~/Library/Preferences/sh.parole.mac.plist"

  caveats <<~EOS
    Parole for Mac is free for 48 hours, then needs a licence from https://parole.sh.
    The open-source CLI is a separate formula: brew install --formula singularityguild/tap/parole
  EOS
end
