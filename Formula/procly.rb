class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "e5f41cd4e4a11279cc8ebdb685585699bea91ffa3bc1b9f780e4350b3917a2ff"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-x86_64-apple-darwin.tar.gz"
      sha256 "41521213a495d337e9210d7d2f59977ce8b73a8e5e5ff9cbc2b78ae964b9c21c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36d75ca9480aa2cf9dac40e848ef8ee302e8557b39342295857c3b88f7738014"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.6/procly-0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6106d8b985d96dda974c1e9b4877a7530dd379c452d6553a41e6a5607999c652"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
