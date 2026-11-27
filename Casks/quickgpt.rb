cask "quickgpt" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.1"
  sha256 arm:   "0f87fe7cd8da01ba8a6308f4ee56adc1aa8c9ca4cc2897552487409caf7298dc",
         intel: "27631058aa94e52ffc0dd2de38896218602195dde7da6bcdf16485c77509f045"

  url "https://github.com/Ilakiancs/QuickGPT/releases/download/v#{version}/QuickGPT-#{version}-#{arch}.zip"
  name "QuickGPT"
  desc "Lightweight ChatGPT menu bar client"
  homepage "https://github.com/Ilakiancs/QuickGPT"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "QuickGPT.app"

  uninstall quit: "com.personal.QuickGPT"

  zap trash: [
    "~/Library/Caches/com.personal.QuickGPT",
    "~/Library/HTTPStorages/com.personal.QuickGPT.binarycookies",
    "~/Library/Preferences/com.personal.QuickGPT.plist",
    "~/Library/WebKit/com.personal.QuickGPT",
  ]
end
