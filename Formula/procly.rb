class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.6.0/procly-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "53f68614c41b9bd01b1ff9b8a6468eb00e436d8d679378a75c3da111b375e7d5"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.6.0/procly-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "9ee02fad3974d4a2453dde8d97705709f78b0c369cbeedb8a1859c506504ecf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.6.0/procly-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fdb764cf276b016a2a919542364132f07cc3a9eebd78f2c49f33ed79eb1a306"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.6.0/procly-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e4c8a5f392091cf0781d84c161d1c26e524578890d80004790ab94f578c4633"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
