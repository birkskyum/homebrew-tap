class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.17/manby-aarch64-apple-darwin.tar.gz"
      sha256 "e09716b623f3a6709b4209ebb75b4a010f9b5fed324a98ced24f313c9b20ab6a"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.17/manby-x86_64-apple-darwin.tar.gz"
      sha256 "3661de85b154031a48d186770fb61c54316b2ac3e9c4a86fb8d8458a73102bb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.17/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61b22bb8da0660f92fac22ceb22d4d94a896cc97a09c1cc2a19f75200265697c"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.17/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2489f8a318fb3179cb46c0834a14d821e0262e59aa8e8ae685e85835e004baaf"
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
