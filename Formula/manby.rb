class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.14/manby-aarch64-apple-darwin.tar.gz"
      sha256 "b448ce3865b08be2e184369f01211917c65cd13293802e3285121f4cc9f1bdd6"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.14/manby-x86_64-apple-darwin.tar.gz"
      sha256 "5f0b626d832a095d2a9bb7466c3644d36b059662cd675d54651bed7c56f4b002"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.14/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36d998aeb190c2b5b2023d4d62604fa80c904b12fb1ec64d03270b066cd34ff8"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.14/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ce6b37ca727ecaad45813236679ec7e1cd598dbb5f129dfa8bf5df73b250cc6"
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
