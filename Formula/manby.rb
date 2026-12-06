class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.16/manby-aarch64-apple-darwin.tar.gz"
      sha256 "ba319b234bb3be7fb9c508f92425f679db52a34868c1f7ca6a40490c23b90cca"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.16/manby-x86_64-apple-darwin.tar.gz"
      sha256 "4e7a69010089413464a89ff631c0e650f4899c2f6659c733262008d45be67d91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.16/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a33eb4fa213212197eb0108b0eb33c2b499b7345f698d910874888dc013d7fae"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.16/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c28e909f82bd4bc5f6aacd905ffd094fb1df8ae0dfa76d51a75f7a437a4fe46"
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
