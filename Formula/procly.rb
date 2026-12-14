class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "7bc80710ca40876cce9b7e580c32a0d5ee474ea9911d588bde98a8e6a32b8020"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-x86_64-apple-darwin.tar.gz"
      sha256 "3ac11e3471389c05c700b6690532b83fb260a383b1102ed0a28d37c63b3bbc61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49997401394468ea3c12e72e3a3e7151a1aa843d4a6f9e0d641aeaa2b0ba384c"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97a30890e2b8c7b89b1cdfc7dc2562712b2f4e1f13fe27da6ca70bbb97f71e66"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
