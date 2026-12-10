class Dibs < Formula
  desc "Local execution ledger for AI agents"
  homepage "https://github.com/abevz/dibs"
  version "0.4.1"
  license "Apache-2.0"

  on_arm do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.4.1/dibs_darwin_arm64.tar.gz"
      sha256 "91defdf1152866663aa2b7cf1023f715d3c6648a1df53a5e8b4273ab2884c3e4"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.4.1/dibs_linux_arm64.tar.gz"
      sha256 "3fe0c0e00f867e84b6f56cc4e84f648229c033ba8f6dba6fca374b291d983ead"
    end
  end

  on_intel do
    on_macos do
      url "https://github.com/abevz/dibs/releases/download/v0.4.1/dibs_darwin_amd64.tar.gz"
      sha256 "f6d3d574c9f3fc5cbce9e3e98982830cc053d76a2122626c23360d20a35d2ef3"
    end
    on_linux do
      url "https://github.com/abevz/dibs/releases/download/v0.4.1/dibs_linux_amd64.tar.gz"
      sha256 "6e2fe93cbddc9751214c46c05eabb23b30d2f4e847ceadf0419f006ac4319425"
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
