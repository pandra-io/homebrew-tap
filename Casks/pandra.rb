# Written by .github/workflows/update.yml; do not edit by hand.
cask "pandra" do
  version "0.2.0"

  on_macos do
    on_arm do
      sha256 "d471c7f0c64543c29f20948b9b0b8878e000149e27b175d5e0b6540accd97e34"
      url "https://github.com/pandra-io/pandra/releases/download/v0.2.0/pandra-aarch64-apple-darwin.tar.gz"

      binary "pandra-aarch64-apple-darwin/pandra"
    end
    on_intel do
      sha256 "95d4b6ee1a83e19bdcdff4464545789cfac8b79b8f80c0fa323e895b6614a628"
      url "https://github.com/pandra-io/pandra/releases/download/v0.2.0/pandra-x86_64-apple-darwin.tar.gz"

      binary "pandra-x86_64-apple-darwin/pandra"
    end
  end
  on_linux do
    on_arm do
      sha256 "2f1159fdc45b69a0e45d5127587d0ad3f0601dfe303131e25f8971cd177bd19e"
      url "https://github.com/pandra-io/pandra/releases/download/v0.2.0/pandra-aarch64-unknown-linux-musl.tar.gz"

      binary "pandra-aarch64-unknown-linux-musl/pandra"
    end
    on_intel do
      sha256 "d273ad702035d27ff5c74788e02f8d247abe60826790c016b3357b6b0c3668c0"
      url "https://github.com/pandra-io/pandra/releases/download/v0.2.0/pandra-x86_64-unknown-linux-musl.tar.gz"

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
