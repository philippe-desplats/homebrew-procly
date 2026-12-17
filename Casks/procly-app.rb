cask "procly-app" do
  version "0.6.0"

  on_arm do
    sha256 "95a25118a6a45141e36f27b9a36e8ba3cf49e841c0fa611534ca110d04ea6081"
    url "https://github.com/philippe-desplats/procly/releases/download/v#{version}/Procly-#{version}-aarch64-apple-darwin.dmg"
  end
  on_intel do
    sha256 "c39c08252ab766560f02689b34bb25444739f0e006c40458ed6de089c53320c8"
    url "https://github.com/philippe-desplats/procly/releases/download/v#{version}/Procly-#{version}-x86_64-apple-darwin.dmg"
  end

  name "Procly"
  desc "Desktop app for the Procly supervisor, with the procly command line"
  homepage "https://github.com/philippe-desplats/procly"

  depends_on macos: :ventura

  app "Procly.app"
  # The command line is the sidecar of the app, the one the app itself starts the Daemon with.
  binary "#{appdir}/Procly.app/Contents/MacOS/procly"
end
