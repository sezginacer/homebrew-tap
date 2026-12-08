class Chokepoint < Formula
  desc "Simulated external service for load testing a dependency bottleneck"
  homepage "https://github.com/sezginacer/chokepoint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.1/chokepoint-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "74ec7f3e8b488670b63e1387b4bf84f12fa93ba561347a08e9082334014e0cc1"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.1/chokepoint-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "46e002881890c016e5232f816f6a6be2a9cae40039b5bce9063c98a98b06b9f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.1/chokepoint-v0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "efd9261666835343eab06ef62a37972aa6ab004f6659c10ecca47b454eeea905"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.1/chokepoint-v0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af014011b076b9bc954f3e0128a3bde794102962285fc44d145453d1e53dbfa9"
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
