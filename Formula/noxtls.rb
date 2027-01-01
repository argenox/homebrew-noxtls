# noxtls formula version: 0.5.50
class Noxtls < Formula
  desc "Lightweight TLS and cryptography library for embedded systems"
  homepage "https://noxtls.com"
  url "https://github.com/argenox/noxtls/archive/refs/tags/v0.5.50.tar.gz"
  sha256 "f97b2b48e5df99fc6837a2a7994d30272f29f74d54b326e423be1746408d9e67"
  license "GPL-2.0"
  head "https://github.com/argenox/noxtls.git", branch: "master"

  depends_on "cmake" => :build
  depends_on "ninja" => :build

  def install
    system "cmake", "-S", ".", "-B", "build",
                    "-DBUILD_SHARED_LIBS=OFF",
                    "-DBUILD_TESTS=OFF",
                    "-DBUILD_APPLICATIONS=ON",
                    "-DBUILD_BOGO_SHIM=OFF",
                    "-DCMAKE_BUILD_TYPE=Release",
                    *std_cmake_args
    system "cmake", "--build", "build", "--parallel"
    system "cmake", "--install", "build"
  end

  def caveats
    <<~EOS
      NoxTLS is dual-licensed under GPLv2 or a commercial license from Argenox.
      See LICENSE.md in the source tree for details.

      Short CLI names are installed with a noxtls- prefix to avoid PATH
      collisions, for example: noxtls-base64, noxtls-aes, noxtls-sha,
      noxtls-cert, noxtls-prime, noxtls-tls_test, noxtls-dtls_psk_test.

      CMake consumers: find_package(NoxTLS) and link NoxTLS::noxtls
      pkg-config: pkg-config --cflags --libs noxtls
    EOS
  end

  test do
    assert_match "Supported Commands", shell_output("#{bin}/noxtls -h")
    assert_match "Usage:", shell_output("#{bin}/tlscurl -h")
    assert_match "Commands", shell_output("#{bin}/certgen -h")
    assert_path_exists lib/"libnoxtls_tls.a"
    assert_path_exists include/"noxtls_version.h"
    assert_path_exists lib/"pkgconfig/noxtls.pc"
    assert_path_exists lib/"cmake/NoxTLS/NoxTLSConfig.cmake"

    (testpath/"test.c").write <<~EOS
      #include "noxtls_version.h"
      #include <stdio.h>
      int main(void) {
        printf("%s\\n", NOXTLS_VERSION_STRING);
        return 0;
      }
    EOS
    system ENV.cc, "test.c", "-o", "test",
           "-I#{include}",
           "-I#{include}/utility",
           "-I#{include}/noxtls-lib"
    assert_match version.to_s, shell_output("./test")
  end
end
