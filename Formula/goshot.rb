class Goshot < Formula
  desc "Wayland-native screenshot editor, offline OCR, Pin window, and MP4 recorder"
  homepage "https://github.com/qzartec/goshot"
  version "1.3.0"
  license "Apache-2.0"

  on_linux do
    on_intel do
      url "https://github.com/qzartec/goshot/releases/download/v1.3.0/goshot-1.3.0-x86_64.AppImage",
          using: :nounzip
      sha256 "3df9b8e83b7a4445d2774edfc7059ecbf1478c80fbcb4232f803d1490d5ce296"
    end
  end

  def install
    bin.install "goshot-#{version}-x86_64.AppImage" => "goshot"
    chmod 0755, bin/"goshot"
  end

  test do
    assert_path_exists bin/"goshot"
    assert_predicate bin/"goshot", :executable?
  end
end
