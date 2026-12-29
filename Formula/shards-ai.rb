# Made by release/pack.sh in https://gitlab.peapod.fyi/ks1686/shards; change it there.
class ShardsAi < Formula
  desc "One program for everything you do with AI models, on your own machines"
  homepage "https://gitlab.peapod.fyi/ks1686/shards"
  version "0.1.0"
  license all_of: ["MIT", "Apache-2.0", "LGPL-2.1-or-later"]

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.1.0/downloads/shards-macos-arm64.gz"
      sha256 "51122f34012f39dd3ab059b401344847dd185e43b73375e208431d8a6cf8878b"
    end
    on_intel do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.1.0/downloads/shards-macos-x64.gz"
      sha256 "854f0041909f3200041f207c34f6363c718956f9d604f985f7c3a865c3d81cca"
    end
  end
  on_linux do
    on_arm do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.1.0/downloads/shards-linux-arm64.gz"
      sha256 "5fc3f022fe71586e1dfb7ab1d4c798a73d03c6a05b0459042220b9d176286681"
    end
    on_intel do
      url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.1.0/downloads/shards-linux-x64.gz"
      sha256 "f874402dde0cb35ac24e31ddb50667d72f8a6597c8ee6f916610e47fdaee5d92"
    end
  end

  conflicts_with "crystal", because: "both install a `shards` command"

  resource "licenses" do
    url "https://gitlab.peapod.fyi/ks1686/shards/-/releases/v0.1.0/downloads/LICENSES"
    sha256 "eb8194eb087dbe53ffcb06ca718495ec971358a196f4b46dcd145d161d313b24"
  end

  def install
    bin.install Dir["shards-*"].first => "shards"
    prefix.install resource("licenses")
  end

  test do
    assert_equal "shards #{version}", shell_output("#{bin}/shards --version").strip
  end
end
