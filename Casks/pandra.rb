# Written by .github/workflows/update.yml; do not edit by hand.
cask "pandra" do
  version "0.1.1"

  on_macos do
    on_arm do
      sha256 "f4532eecdace8b76678586897f59545b3fa4c002df94cc7bde3781c593023021"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.1/pandra-aarch64-apple-darwin.tar.gz"

      binary "pandra-aarch64-apple-darwin/pandra"
    end
    on_intel do
      sha256 "e7bb1081ec490e978262ee1b6aea1980db34b05be19c06b2ae0eb4180fcc1bec"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.1/pandra-x86_64-apple-darwin.tar.gz"

      binary "pandra-x86_64-apple-darwin/pandra"
    end
  end
  on_linux do
    on_arm do
      sha256 "53eff2c7f926c84dffb56fa958d04926a33e463a9956edc3d3c563d1c396a117"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.1/pandra-aarch64-unknown-linux-musl.tar.gz"

      binary "pandra-aarch64-unknown-linux-musl/pandra"
    end
    on_intel do
      sha256 "383af6b4892ac077214d1731285a2a47dbd4473d1e5916af4e4e04368f29b50f"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.1/pandra-x86_64-unknown-linux-musl.tar.gz"

      binary "pandra-x86_64-unknown-linux-musl/pandra"
    end
  end

  name "Pandra"
  desc "Declarative, portable, and reproducible AI agents"
  homepage "https://pandra.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The macOS binary is signed ad hoc, not notarized, so Gatekeeper would refuse it while it
  # carries the quarantine attribute the download gave it.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
    end
  end
end
