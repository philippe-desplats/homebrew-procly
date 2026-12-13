class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.4/procly-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "8197d50ec1317d8558d46665561bc0193f631e3f581bdeb3b51957216dc4f815"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.4/procly-0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "bd5f20aec73a58e738fe79d40cc04ed408b40fd44bc97b24c15841f9cc793fc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.4/procly-0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09ee01087ad147a9d5f664c2e2d205af8d909eb556a8177f04458ae7a802d761"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.4/procly-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82a3d9f783ea3f5a3d556165f3a71893a2643e6d3db87584f69619154e91188c"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
