# Written by .github/workflows/update.yml; do not edit by hand.
cask "pandra" do
  version "0.1.0"

  on_macos do
    on_arm do
      sha256 "7cded1cabf96e4c0383eeff68205d77c9f5e9760f2070be97a8ce9595aaff867"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-aarch64-apple-darwin.tar.gz"

      binary "pandra-aarch64-apple-darwin/pandra"
    end
    on_intel do
      sha256 "ab4eeffa78fcbe749646b6b4b12c37ca88b310bb87f8197e3af0333c41ef3469"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-x86_64-apple-darwin.tar.gz"

      binary "pandra-x86_64-apple-darwin/pandra"
    end
  end
  on_linux do
    on_arm do
      sha256 "bdd6591e97c7ad0ba074147fe7f00342bd73b95afcd06a0cf1e60d161866cf1f"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-aarch64-unknown-linux-musl.tar.gz"

      binary "pandra-aarch64-unknown-linux-musl/pandra"
    end
    on_intel do
      sha256 "d747d873436fa84cde1f7201b1969ba3f4ebc2dc7629ec03ae2f4c9634dbe419"
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-x86_64-unknown-linux-musl.tar.gz"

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
