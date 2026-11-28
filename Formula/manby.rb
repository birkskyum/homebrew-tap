class Manby < Formula
  desc "Builds vector tilesets like tippecanoe, several times faster"
  homepage "https://birkskyum.github.io/manby/"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.13/manby-aarch64-apple-darwin.tar.gz"
      sha256 "cd49e33297d99abdf08df4448d94a9207053c70ff447f6e1ae735038e88b6008"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.13/manby-x86_64-apple-darwin.tar.gz"
      sha256 "033dff04da37ef11457732545f5563957d17ca6fc887ae11809adcd76d2dd37a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.13/manby-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7091518ba0d7d12e53aa50bd2612a89975b25782b6d8bf585af63e79644eaf02"
    end
    on_intel do
      url "https://github.com/birkskyum/manby/releases/download/v0.2.13/manby-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e0e2b02c0e839b3b4342ddc7bd814d3aad4a3939ca69a3b63d84d8363dad0be"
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
