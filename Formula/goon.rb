class Goon < Formula
  desc "Pseudonymous gooner.sh link repo CLI"
  homepage "https://gooner-api.code-df4.workers.dev"
  url "https://gooner-api.code-df4.workers.dev/download/goon.mjs", using: :nounzip
  version "0.1.0"
  sha256 "01b5bb66cce774c0f6762e30e162b0650f7cf855092a6eb3f9c1c6de3623b0f5"
  license :cannot_represent

  depends_on "node"

  def install
    bin.install cached_download => "goon"
  end

  test do
    assert_match "goon CLI", shell_output("#{bin}/goon --help")
  end
end
