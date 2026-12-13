class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.20/manby-aarch64-apple-darwin.tar.gz"
      sha256 "c0e2d5d4cec164dd401aab247caf4a7fb953bb0abc5d00c843080b1ad12a3d00"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.20/manby-x86_64-apple-darwin.tar.gz"
      sha256 "3c1b53c093e5d5ad31bdf0b893e02f9085fa7102692643015212c678dd8e8f29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.20/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62eee9b8b222be195125181ccec85d23abd1b7c3b4ed672f8c01bdef84465aa9"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.20/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9626c6f3142c7a546903e2bb0624a2b122acebe74e464fe7d2a6cf63d0158472"
    end
  end

  def install
    bin.install "manby"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/manby --version 2>&1")
    (testpath/"in.geojson").write <<~JSON
      {"type":"Feature","properties":{},"geometry":{"type":"LineString","coordinates":[[11.4,48.2],[11.5,48.3]]}}
    JSON
    system bin/"manby", "-q", "-z5", "-o", "out.pmtiles", "in.geojson"
    assert_path_exists testpath/"out.pmtiles"
  end
end
