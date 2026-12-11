class Chokepoint < Formula
  desc "Simulated external service for load testing a dependency bottleneck"
  homepage "https://github.com/sezginacer/chokepoint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.5/chokepoint-v0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "5490089e0817d1e6eb09b89624cef1c9605acfabb80dcc46588b50f87cae2471"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.5/chokepoint-v0.4.5-x86_64-apple-darwin.tar.gz"
      sha256 "ab10d343dfb4eaed59999aa7ed51c07ff8052b5274c42b4e12d63b7f32c5ec24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.5/chokepoint-v0.4.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d57766e0d403a10eaa922bdf4cb6bf4943c428c90330836c9b08702715b036c8"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.5/chokepoint-v0.4.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6a530d1619caff61a178ecb5d231e7baa8f89b0b137d3934a6d5aa22b8ce698"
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
