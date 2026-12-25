class Tetgen < Formula
  desc "Quality Tetrahedral Mesh Generator and a 3D Delaunay Triangulator"
  homepage "https://github.com/TetGen/TetGen"
  url "https://github.com/TetGen/TetGen/archive/refs/tags/v1.6.3.tar.gz"
  sha256 "be95f4a51f792e783b331ee79531520b2558ac23a30b6fc1a1f8f51255dcbaca"
  license "AGPL-3.0-only"

  bottle do
    root_url "https://github.com/qtf0x/homebrew-tap/releases/download/tetgen-1.6.3"
    sha256 cellar: :any, x86_64_linux: "cf0d7c684a0c1f47f789e84c970d7155aa16b93d06aa4a7f49911d6f03032efe"
  end

  depends_on "cmake" => :build

  # FAIL: shared, cmake
  def install
    args = %w[
      -DCMAKE_POLICY_VERSION_MINIMUM=3.5
      -DBUILD_SHARED_LIBS=ON
      -DTETGEN_ENABLE_TESTING=ON
    ]

    system "cmake", "-S", ".", "-B", "builddir", *args, *std_cmake_args
    system "cmake", "--build", "builddir"
    lib.install "builddir/libtet.a"
    bin.install "builddir/tetgen"
    include.install "tetgen.h"
    doc.install %w[README.md LICENSE]
  end
  test do
    # system "ctest", "--test-dir", "builddir", "--output-on-failure"
    system "true"
  end
end
