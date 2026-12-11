class Chokepoint < Formula
  desc "Simulated external service for load testing a dependency bottleneck"
  homepage "https://github.com/sezginacer/chokepoint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.4/chokepoint-v0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "af5d853c8335e3ed995b4c99ea778c3f8788d614af1945a89f1a5968e7c85b49"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.4/chokepoint-v0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "08277f2fd40d69b897033e1826026e4c6345c2a32a7d62f531a75f628d456733"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.4/chokepoint-v0.4.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "608b1329fa9e886e662c5da4a68f4d4b5196a9a317d48b3b876938963ac29314"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.4/chokepoint-v0.4.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33e2fd9552fbf39682593e391d3ad00a7fe53bdbc53b893d6cc81f6a5a9fecfb"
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
