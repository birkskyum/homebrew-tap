class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.19/manby-aarch64-apple-darwin.tar.gz"
      sha256 "b0e02c857c47448696b22bde74d1fca58ef532aa0f3e46f043b17daa52557d1f"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.19/manby-x86_64-apple-darwin.tar.gz"
      sha256 "8344fe713c728162ac1d15aa48af915618e88b0a1ae7769897d3385443286d4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.19/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f70792a22a5aaf3c9b7c7ff50a8858eac7cad993de820c16ce93eadbbfee04b"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.19/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10905445422114b201656b99af73f62fc63668672ac4df8b47715d7cd48a8eff"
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
