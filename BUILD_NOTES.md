# Build notes for Blender 4.5.9 Jetson Orin

Generated from local patched source tree:

- Source path: /home/bluevisor/Developer/blender-v4.5.9-src
- Upstream tag: v4.5.9
- Patch file: patches/4.5.9-jetson-orin.patch

Important local-build characteristics:

- Built on ARM64 Linux / Jetson Orin.
- Uses source build because official Blender Linux binaries are x86_64.
- CUDA kernels target Orin sm_87.
- Runtime package includes the installed Blender directory plus local shared-library/Python runtime pieces needed by this build.
- This is not an official Blender Foundation release.
