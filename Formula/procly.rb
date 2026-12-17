class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.0/procly-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "ff6599baadb5806ad6afc4255eb3fd38e0e61d0319cba5769d1d08bd9c2ba88d"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.0/procly-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "1b762f1d2048c0d3be4d974a26a78ad807151300ef34c910b86e4b42d3b983e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.0/procly-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69513fa5d864afdc4a1ca3a8259e78c6b75f06033f30154fac037a3b079157bd"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.0/procly-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "566bbc648a140681922432456fb43c81e0f27a6ba8c5cd803e5d2b24674e9c08"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
