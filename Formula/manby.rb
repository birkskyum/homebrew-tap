class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.18/manby-aarch64-apple-darwin.tar.gz"
      sha256 "5bfc443b77e3f06ee725314851636942a39536e04484f2053aede013bbd0f567"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.18/manby-x86_64-apple-darwin.tar.gz"
      sha256 "e038281aa0ccbf67d6fe83dd6c9d66a92337987eccb4c7ca0a5166f42cb77c2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.18/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd5fc7b40596a17f9693ecd6f2aa53a7269252d0e6c01a51e0685ff94075b08d"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.18/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c781582d41e73bab02c117da53cc24dbc3b41babe8f7192416397f5a69cd5088"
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
