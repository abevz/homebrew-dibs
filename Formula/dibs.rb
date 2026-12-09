class Dibs < Formula
  desc "Local execution ledger for AI agents"
  homepage "https://github.com/abevz/dibs"
  version "0.4.0"
  license "Apache-2.0"

  on_arm do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.4.0/dibs_darwin_arm64.tar.gz"
      sha256 "933e448ea85b38688efb10b82dd9420f67695766468b390fb5c82d4aa33d8515"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.4.0/dibs_linux_arm64.tar.gz"
      sha256 "922f6e98d844a7ff832fcd829e9f8cad6b118040ecb4ebb0ad3115249d4313fc"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.4.0/dibs_darwin_amd64.tar.gz"
      sha256 "62bd93123785d39b11a3e2bfbed26700607b7d7733515127e580bde48329ff47"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.4.0/dibs_linux_amd64.tar.gz"
      sha256 "169239b574c827709dd80affd34fb85091413a220cc7c516c9d61552e5ffd99b"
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
