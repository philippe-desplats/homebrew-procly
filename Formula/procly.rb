class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.1/procly-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "0be2c3996f124b278ad3eb1b88f9ab9096f22df3c1a7ecf8085b33321c54bf3c"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.1/procly-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "56c2409108f60fdc4d4e78c07bf786f8b6cfcc7d771298c92f45bf9e052f0df1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.1/procly-0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "074b6539cfabdf189724859a90e85ef2e534b6c712e7c11a76ecae6f8473bd7b"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.7.1/procly-0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b642dc9ad1984c002b08d75facadca9fc0284948e05a2e0d44d86721731ebd15"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
