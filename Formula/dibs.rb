class Dibs < Formula
  desc "Local execution ledger for AI agents"
  homepage "https://github.com/abevz/dibs"
  version "0.4.2"
  license "Apache-2.0"

  on_arm do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.4.2/dibs_darwin_arm64.tar.gz"
      sha256 "bbaacc4b8206697d5f132b4fd856b3afdbef9fac2035a1127225305b7fa11b8c"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.4.2/dibs_linux_arm64.tar.gz"
      sha256 "5bb7f1728178bad5c6c524ae64c25d26843cbbfc17d99dadf1949d7ae753d8d2"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.4.2/dibs_darwin_amd64.tar.gz"
      sha256 "43f3168d073c91823f43a93a827969207bacec82617ddb19ac841b0a270d14c1"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.4.2/dibs_linux_amd64.tar.gz"
      sha256 "f63d161abdd94c4aae3fe4057a2787cd2f702a54b35b5d83bc1d703fa4119973"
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
