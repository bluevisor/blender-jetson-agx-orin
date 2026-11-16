#!/usr/bin/env bash
# Configure Blender 5.3.0 for Jetson Orin (Orin-tuned); flags carried over from build_blender-v5.2.2-jetson.
# Uses OIIO 3.1.13.1 + fmt 12.1.0 built locally (blender-local-deps OIIO 2.2/fmt 8 are too old for 5.2).
# Their include dirs are passed as -I so they win over the stale copies in blender-local-deps/usr/include.
cd "$(dirname "$0")"
export LD_LIBRARY_PATH=/home/bluevisor/Developer/blender-local-deps/usr/lib/aarch64-linux-gnu:/home/bluevisor/Developer/blender-local-deps/lib
/usr/bin/cmake /home/bluevisor/Developer/blender-v5.3.0-src -G "Unix Makefiles" \
  -C /home/bluevisor/Developer/blender-v5.3.0-src/build_files/cmake/config/blender_jetson_orin.cmake \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_COMPILER=/home/bluevisor/Developer/micromamba-root/envs/gcc14/bin/aarch64-conda-linux-gnu-gcc -DCMAKE_CXX_COMPILER=/home/bluevisor/Developer/micromamba-root/envs/gcc14/bin/aarch64-conda-linux-gnu-g++ \
  -DCMAKE_C_FLAGS="-mcpu=cortex-a78ae -idirafter /usr/include" -DCMAKE_CXX_FLAGS="-mcpu=cortex-a78ae -I/home/bluevisor/Developer/oiio-v3.1.13.1-install/include -I/home/bluevisor/Developer/fmt-12.1.0-install/include -idirafter /usr/include" \
  -DCMAKE_PREFIX_PATH="/home/bluevisor/Developer/blender-local-deps;/home/bluevisor/Developer/blender-local-deps/usr;/usr" \
  -DCMAKE_INCLUDE_PATH="/home/bluevisor/Developer/blender-local-deps/include;/home/bluevisor/Developer/blender-local-deps/usr/include;/usr/include" \
  -DCMAKE_LIBRARY_PATH="/home/bluevisor/Developer/blender-local-deps/lib;/home/bluevisor/Developer/blender-local-deps/usr/lib/aarch64-linux-gnu;/usr/lib/aarch64-linux-gnu" \
  -DEigen3_DIR=/home/bluevisor/Developer/blender-local-deps/usr/share/eigen3/cmake \
  -DImath_DIR=/usr/lib/aarch64-linux-gnu/cmake/Imath \
  -DWITH_OPENCOLORIO=ON -DOPENCOLORIO_ROOT_DIR=/home/bluevisor/Developer/opencolorio-v2.5.0-install -DOpenColorIO_DIR=/home/bluevisor/Developer/opencolorio-v2.5.0-install/lib/cmake/OpenColorIO \
  -DOpenEXR_ROOT=/home/bluevisor/Developer/openexr-v3.1.13-install -DOpenEXR_DIR=/home/bluevisor/Developer/openexr-v3.1.13-install/lib/cmake/OpenEXR \
  -DOpenImageIO_DIR=/home/bluevisor/Developer/oiio-v3.1.13.1-install/lib/cmake/OpenImageIO \
  -DTBB_DIR=/usr/lib/aarch64-linux-gnu/cmake/TBB \
  -Dfmt_DIR=/home/bluevisor/Developer/fmt-12.1.0-install/lib/cmake/fmt \
  -DSSE2NEON_INCLUDE_DIR=/home/bluevisor/Developer/blender-local-deps/sse2neon \
  -DCUDA_NVCC_EXECUTABLE=/usr/local/cuda/bin/nvcc \
  -DCUDA_HOST_COMPILER=/usr/bin/g++ -DCUDA_NVCC_FLAGS="-allow-unsupported-compiler;-ccbin=/usr/bin/g++" \
  -DWITH_GPU_SHADER_CPP_COMPILATION=OFF \
  -DCMAKE_EXE_LINKER_FLAGS="-Wl,-rpath-link,/usr/lib/aarch64-linux-gnu -Wl,--allow-shlib-undefined" \
  -DCMAKE_SHARED_LINKER_FLAGS="-Wl,-rpath-link,/usr/lib/aarch64-linux-gnu" \
  -DCMAKE_MODULE_LINKER_FLAGS="-Wl,-rpath-link,/usr/lib/aarch64-linux-gnu" \
  "$@"
