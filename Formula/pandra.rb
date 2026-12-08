# Written by .github/workflows/update.yml; do not edit by hand.
class Pandra < Formula
  desc "Declarative, portable, and reproducible AI agents"
  homepage "https://pandra.io"
  version "0.1.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-aarch64-apple-darwin.tar.gz"
      sha256 "7cded1cabf96e4c0383eeff68205d77c9f5e9760f2070be97a8ce9595aaff867"
    end
    on_intel do
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-x86_64-apple-darwin.tar.gz"
      sha256 "ab4eeffa78fcbe749646b6b4b12c37ca88b310bb87f8197e3af0333c41ef3469"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdd6591e97c7ad0ba074147fe7f00342bd73b95afcd06a0cf1e60d161866cf1f"
    end
    on_intel do
      url "https://github.com/pandra-io/pandra/releases/download/v0.1.0/pandra-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d747d873436fa84cde1f7201b1969ba3f4ebc2dc7629ec03ae2f4c9634dbe419"
    end
  end

  def install
    bin.install "pandra"
  end

  test do
    assert_match "pandra #{version} ", shell_output("#{bin}/pandra version")
  end
end
