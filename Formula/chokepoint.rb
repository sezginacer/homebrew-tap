class Chokepoint < Formula
  desc "Simulated external service for load testing a dependency bottleneck"
  homepage "https://github.com/sezginacer/chokepoint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.2/chokepoint-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "7b76e9e0448227cd50e3ed906469bcf0a54c782ce1a994b90fdb4238062d754e"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.2/chokepoint-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "073cf64b33118918aa432084f3cec15f5d8118436205eec527e6a59f4e7e0d97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.2/chokepoint-v0.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aeb63ae32405fe10d0f76a7bf0b061da7e9b3877aeeb1ee654ae03522f25a39c"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.2/chokepoint-v0.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b6efaa4562865fb561f0d10154e83dea6d98a2e92820f4622114025a949ded1"
    end
  end

  def install
    bin.install "chokepoint"
    # The example config, sample specs and k6 scenario, under $(brew --prefix)/share/chokepoint.
    pkgshare.install "config.yaml", "examples", "k6"
  end

  test do
    assert_match "simulates an external service", shell_output("#{bin}/chokepoint --help")
    (testpath/"api.yaml").write <<~YAML
      openapi: 3.0.0
      info: { title: Test, version: "1" }
      paths:
        /ping:
          get:
            responses:
              "200": { description: ok }
    YAML
    assert_match "/ping", shell_output("#{bin}/chokepoint import api.yaml")
  end
end
