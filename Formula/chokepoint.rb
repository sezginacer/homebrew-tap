class Chokepoint < Formula
  desc "Simulated external service for load testing a dependency bottleneck"
  homepage "https://github.com/sezginacer/chokepoint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.6/chokepoint-v0.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "24cf4c2fa17c10fabde4d17fd17ab7da7068dea45aed7800a922ed26b21e7ef4"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.6/chokepoint-v0.4.6-x86_64-apple-darwin.tar.gz"
      sha256 "f33a62339223f18db28b9af635e22a506d90076530f0e8710740fb0b48a0963f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.6/chokepoint-v0.4.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c11cf8902354b5703ee1b9a4c90f01a445c668da6f11380af1078c0c874734d"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.6/chokepoint-v0.4.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bcf75a166c23a39b487bd490448e1c45ea0002baf0d3794716dd9db2fb242d43"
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
