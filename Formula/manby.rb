class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.15/manby-aarch64-apple-darwin.tar.gz"
      sha256 "9d96038cd5a3cb3569bea8a0d6d503b1ab6ee754b4bab82e40fce421eb068984"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.15/manby-x86_64-apple-darwin.tar.gz"
      sha256 "f2fce3c62de09af9284ea420e4016126007d023cf50f9a4ce4e5752d9ea5dec7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.15/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e25209f55cc51b4c2f7424d018d02de161e73fd4acf97cf84fb3a59516d76a5"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.15/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2b64a9a50ca36b987e7cb7fd3cdca759e0c66e129f957cbe8b50302c0cda397"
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
