cask "procly-app" do
  version "0.5.3"

  on_arm do
    sha256 "992e49a8deb36e9b07e2ce05eff38ef2de5b168c89fa3ee6abdcb9cbdf25ab5d"
    url "https://github.com/philippe-desplats/procly/releases/download/v#{version}/Procly-#{version}-aarch64-apple-darwin.dmg"
  end
  on_intel do
    sha256 "ca90cbbc783fb39a316dad086fec1cc4cef3c95d5e7a5092afaa92f3bf040a66"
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
