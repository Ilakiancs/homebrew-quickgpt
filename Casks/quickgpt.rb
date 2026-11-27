cask "quickgpt" do
  version "1.0.0"
  sha256 "643281b4bdde837a7b7a2f331954d01833207be3c6c822de374d6bf8e4d87f8d"

  url "https://github.com/Ilakiancs/QuickGPT/releases/download/v#{version}/QuickGPT.zip"
  name "QuickGPT"
  desc "Lightweight ChatGPT menu bar client for macOS"
  homepage "https://github.com/Ilakiancs/QuickGPT"

  app "QuickGPT.app"

  zap trash: [
    "~/Library/Preferences/com.personal.QuickGPT.plist",
  ]
end
