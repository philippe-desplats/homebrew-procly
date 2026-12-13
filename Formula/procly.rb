class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.3/procly-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "d85ddc90efc16cb405016600d860e9608e27d47dde383f0ad12ddaef86c67521"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.3/procly-0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "f87b09c181542b93b61c423e926e8fa9f57dd7fbcf1242faeb86312691537a66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.3/procly-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f844c8acd4a034248c410f7fc01479bba05b689cd573f7ef9137653a8662b158"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.3/procly-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f06cfe72b641acb10ed6c87db84474070519259e664822a8620ecf0467ca4958"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
