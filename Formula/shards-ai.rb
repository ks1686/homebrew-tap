# Made by release/pack.sh in https://gitlab.peapod.fyi/ks1686/shards; change it there.
class ShardsAi < Formula
  desc "One program for everything you do with AI models, on your own machines"
  homepage "https://gitlab.peapod.fyi/ks1686/shards"
  version "0.2.0"
  license all_of: ["MIT", "Apache-2.0", "LGPL-2.1-or-later"]

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.2.0/downloads/shards-macos-arm64.gz"
      sha256 "db6690168f5f973770d194904b09f72b8a35100f3d42539a47ca4559e21a53ab"
    end
    on_intel do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.2.0/downloads/shards-macos-x64.gz"
      sha256 "74ab4c2add95c27f9658f6a8e3da7ed1cc60c08a6147a2998467be31139ceb02"
    end
  end
  on_linux do
    on_arm do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.2.0/downloads/shards-linux-arm64.gz"
      sha256 "c18ad0ae1e4cbf83f8511b725f7854d28ffd5deae493ec285f98a5829aeadcfd"
    end
    on_intel do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.2.0/downloads/shards-linux-x64.gz"
      sha256 "2e3b5f4d86e54bc718d9055fec7dbec5105d4583090a3928ed0fbf635681fc0a"
    end
  end

  conflicts_with "crystal", because: "both install a `shards` command"

  resource "licenses" do
    url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.2.0/downloads/LICENSES"
    sha256 "e3c1f65bff82de98d88bfc9473f302763022605185e784878c55b9fc5df14064"
  end

  def install
    bin.install Dir["shards-*"].first => "shards"
    prefix.install resource("licenses")
  end

  test do
    assert_equal "shards #{version}", shell_output("#{bin}/shards --version").strip
  end
end
