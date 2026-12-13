class Procly < Formula
  desc "Supervisor so coding agents never duplicate processes, containers or ports"
  homepage "https://github.com/philippe-desplats/procly"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.2/procly-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "c238024645c7883e3cabe485a6f30e416bf3373572d4951adf01f488d5ee9345"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.2/procly-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "4236e43a6a39d5a02377ab648385370ed195fe910bf408a5e347f4d5142c2386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.2/procly-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a3df6982fff8354a857241e2f89e2db2bb9f693c58e62770a4430adcd8174f3"
    end
    on_intel do
      url "https://github.com/philippe-desplats/procly/releases/download/v0.5.2/procly-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4bd1960d3590244bd6619106a5d858935bfd5987d727fa21ec2a99cf55c096b"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly --version")
  end
end
