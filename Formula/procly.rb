class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.5/procly-0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "46a56e09f64099b17d5ee842913d711d119dcf0d44b3dab66937a33a228d3477"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.5/procly-0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "28b410cc85fc4f63f48dc6523d38f671d8c145dd27e422541fdd700f3a3d7087"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.5/procly-0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2de18f1fe70221d04c28f83f0688eaa7a1f3ac4702726f2d12a0d98c0810c7ea"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.5/procly-0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ae7b94b0c47320fc33e8fce7b2a6d64c50f5dda3a6aa2f1dff155155e7eea32"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
