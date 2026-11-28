cask "quickgpt" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.2"
  sha256 arm:   "a1ddac9dcead4d11f4bccf796e2a74a3716b133bb9d9d29f0e72134570302722",
         intel: "55c2585698167ff8212e211cb52267d49bccd6960061bdb30586f32677f3d702"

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
