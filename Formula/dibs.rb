class Dibs < Formula
  desc "Local execution ledger for AI agents"
  homepage "https://github.com/abevz/dibs"
  version "0.5.2"
  license "Apache-2.0"

  on_arm do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.5.2/dibs_darwin_arm64.tar.gz"
      sha256 "864e2215956ffd0ada06cce386dc9bddb246ee89efcf94c267170c4e9d3137cc"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.5.2/dibs_linux_arm64.tar.gz"
      sha256 "f45eadbc6447865ffe76a81015b2e4a73a2907f53b54b1482c3374c7b314132e"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.5.2/dibs_darwin_amd64.tar.gz"
      sha256 "f3569f1be8e5130b255d5cab2981664ecc21be827168e2992abfa23a00bcefbb"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.5.2/dibs_linux_amd64.tar.gz"
      sha256 "3883a024ba5b5b8d23a1c4c2a8ce5b0fa8922270acbabbec9780ee1b9223da3d"
    end
  end

  def install
    bin.install "dibs", "dibsd", "dibs-mcp"
    pkgshare.install "LICENSE"
  end

  test do
    system "#{bin}/dibs", "version"
  end
end
