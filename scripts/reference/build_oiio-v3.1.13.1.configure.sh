#!/usr/bin/env bash
# OpenImageIO 3.1.13.1 for Blender 5.2.2 on Jetson Orin (matches upstream versions.cmake).
/usr/bin/cmake -S /home/bluevisor/Developer/oiio-v3.1.13.1-src -B /home/bluevisor/Developer/build_oiio-v3.1.13.1 \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_COMPILER=/home/bluevisor/Developer/micromamba-root/envs/gcc14/bin/aarch64-conda-linux-gnu-gcc -DCMAKE_CXX_COMPILER=/home/bluevisor/Developer/micromamba-root/envs/gcc14/bin/aarch64-conda-linux-gnu-g++ \
  -DCMAKE_C_FLAGS="-idirafter /usr/include" -DCMAKE_CXX_FLAGS="-idirafter /usr/include" \
  -DCMAKE_EXE_LINKER_FLAGS="-Wl,-rpath-link,/usr/lib/aarch64-linux-gnu -Wl,--allow-shlib-undefined" \
  -DCMAKE_PREFIX_PATH=/usr -DCMAKE_LIBRARY_PATH=/usr/lib/aarch64-linux-gnu -DCMAKE_INCLUDE_PATH="/usr/include;/usr/include/aarch64-linux-gnu" \
  -DCMAKE_INSTALL_PREFIX=/home/bluevisor/Developer/oiio-v3.1.13.1-install \
  -DBUILD_SHARED_LIBS=ON -DOIIO_BUILD_TOOLS=ON -DOIIO_BUILD_TESTS=OFF -DBUILD_TESTING=OFF \
  -DSTOP_ON_WARNING=OFF -DOpenImageIO_BUILD_MISSING_DEPS="" \
  -DUSE_PYTHON=OFF -DUSE_QT=OFF -DUSE_NUKE=OFF -DUSE_OPENVDB=OFF -DUSE_FREETYPE=OFF \
  -DUSE_DCMTK=OFF -DUSE_GIF=OFF -DUSE_OPENCV=OFF -DUSE_FFMPEG=OFF -DUSE_PTEX=OFF \
  -DUSE_LIBHEIF=OFF -DUSE_LIBRAW=OFF -DUSE_JXL=OFF -DUSE_OPENJPH=OFF \
  -DUSE_TBB=ON -DTBB_DIR=/usr/lib/aarch64-linux-gnu/cmake/TBB \
  -DUSE_OPENCOLORIO=ON -DOpenColorIO_DIR=/home/bluevisor/Developer/opencolorio-v2.5.0-install/lib/cmake/OpenColorIO \
  -DUSE_OPENJPEG=ON -DOPENJPEG_INCLUDE_DIR=/usr/include/openjpeg-2.4 -DUSE_WEBP=ON -DUSE_EXTERNAL_PUGIXML=OFF \
  -DOpenEXR_ROOT=/home/bluevisor/Developer/openexr-v3.1.13-install -DOpenEXR_DIR=/home/bluevisor/Developer/openexr-v3.1.13-install/lib/cmake/OpenEXR \
  -DImath_DIR=/usr/lib/aarch64-linux-gnu/cmake/Imath \
  -Dfmt_DIR=/home/bluevisor/Developer/fmt-12.1.0-install/lib/cmake/fmt \
  -DRobinmap_ROOT=/home/bluevisor/Developer/robin-map-v1.3.0-src \
  -DCMAKE_INSTALL_RPATH_USE_LINK_PATH=OFF \
  -DCMAKE_INSTALL_RPATH='$ORIGIN/../lib;/home/bluevisor/Developer/micromamba-root/envs/gcc14/lib;/home/bluevisor/Developer/opencolorio-v2.5.0-install/lib;/home/bluevisor/Developer/openexr-v3.1.13-install/lib;/home/bluevisor/Developer/fmt-12.1.0-install/lib' \
  "$@"
