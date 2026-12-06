# Homebrew cask for Rimline. Lives in the tap repository Zawalid/homebrew-rimline as Casks/rimline.rb.
# `scripts/cask.sh <version>` prints this file with the version and the DMG's SHA-256 filled in.
cask "rimline" do
  version "1.2.1"
  sha256 "b856d236f9c6bcbc94c1c9bbf7f9161823316e02b49a2e744b57b508f9308049"

  url "https://github.com/Zawalid/homebrew-rimline/releases/download/v#{version}/Rimline-#{version}.dmg"
  name "Rimline"
  desc "Turns the edges and corners of your trackpad into controls"
  homepage "https://rimline.zawalid.com"

  depends_on macos: :ventura

  app "Rimline.app"

  zap trash: [
    "~/Library/Application Support/Rimline",
    "~/Library/Caches/com.zawalid.rimline",
    "~/Library/Preferences/com.zawalid.rimline.plist",
  ]

  caveats <<~EOS
    Rimline is not signed with an Apple Developer ID yet, so macOS blocks it the first time you open it.
    Choose Open Anyway in System Settings, Privacy & Security, or run:
      xattr -dr com.apple.quarantine #{appdir}/Rimline.app
    Rimline then asks for Accessibility access, which it needs to read your trackpad and move windows.
  EOS
end
