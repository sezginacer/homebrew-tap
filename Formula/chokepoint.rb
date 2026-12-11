class Chokepoint < Formula
  desc "Simulated external service for load testing a dependency bottleneck"
  homepage "https://github.com/sezginacer/chokepoint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.3/chokepoint-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "6652aab9d1fb47c835c7fd1843a21e7550fc24cf2cd16c3b280aa589ddf4281e"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.3/chokepoint-v0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "954d68e92c6a096b4e0179d26c26be4fdc4be4a8fca9ad40a81fcde9155bdff7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.3/chokepoint-v0.4.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1980779a07db3971d6c433aa3ca2bb21e43a332952027a0213aceedf65900763"
    end
    on_intel do
      url "https://github.com/sezginacer/chokepoint/releases/download/v0.4.3/chokepoint-v0.4.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a21b279499f32f6f2b939cf4daa0eb7430b5fc86837b7bf1965c406f175ff15"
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
