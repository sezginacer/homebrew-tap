class Chokepoint < Formula
  desc "Simulated external service for load testing a dependency bottleneck"
  homepage "https://github.com/sezginacer/chokepoint"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.0/chokepoint-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "6bfffeb1862776f59f5924ff8278f45a97edd70745a7d4055a357ab016462de9"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.0/chokepoint-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "a2b4ae79a3c74fb48944bf95e657c0169b3c623ae0524d3c4620c4785eb6bcbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.0/chokepoint-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb85b631e773ca908365b40f21781b8e10f31fb3b16c3b3d163511d80afb533e"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.0/chokepoint-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a8dbae1b0a96031655b137bce2ed6fe3be776aef3baeea27a2b074ad2022ded3"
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
