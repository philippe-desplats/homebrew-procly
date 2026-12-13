cask "procly-app" do
  version "0.5.4"

  on_arm do
    sha256 "038b22d85a45bf17b4baed138ba90b62a4987a1b4bd97a6c85b9a4d3cfdcb647"
    url "https://github.com/philippe-desplats/procly/releases/download/v#{version}/Procly-#{version}-aarch64-apple-darwin.dmg"
  end
  on_intel do
    sha256 "a52eed50ba6e9488d190b6ce641d2c8650f232e9c5e1f354c6fc5bbde5d89589"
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
