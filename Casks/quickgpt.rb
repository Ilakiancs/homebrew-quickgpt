cask "quickgpt" do
  version "1.1.0"
  sha256 "b8ec336807b1275f6b4876f393bb2c778066474665a7577dda07902758fb4f10"

  url "https://github.com/Ilakiancs/QuickGPT/releases/download/v#{version}/QuickGPT.zip"
  name "QuickGPT"
  desc "Lightweight ChatGPT menu bar client for macOS"
  homepage "https://github.com/Ilakiancs/QuickGPT"

  app "QuickGPT.app"

  zap trash: [
    "~/Library/Preferences/com.personal.QuickGPT.plist",
  ]
end
