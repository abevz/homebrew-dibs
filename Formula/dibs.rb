class Dibs < Formula
  desc "Local execution ledger for AI agents"
  homepage "https://github.com/abevz/dibs"
  version "0.5.3"
  license "Apache-2.0"

  on_arm do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.5.3/dibs_darwin_arm64.tar.gz"
      sha256 "9a3c4b4e7c68f3b99a14f6c93a0ff48b7b9925370306eaa320498a347c80edde"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.5.3/dibs_linux_arm64.tar.gz"
      sha256 "1d370447c3860b9c6aaad339433309f2d6c865168848ebeb60f05b5af6f7112e"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.5.3/dibs_darwin_amd64.tar.gz"
      sha256 "9336cddb4167b489ce6e03a5d7931e940881c33dcca96778002acd3f7b401c9d"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.5.3/dibs_linux_amd64.tar.gz"
      sha256 "a506e557cadb29cd843ede8e3346dc7ad2f05bd97a2dda98921b21dbddd2d08e"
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
