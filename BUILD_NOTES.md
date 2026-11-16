# Build notes for Blender 5.3.0 Jetson Orin

Generated from local patched source tree:

- Upstream tag: v5.3.0
- Patch file: patches/5.3.0-jetson-orin.patch (apply with `scripts/apply-patch.sh`)
- Reference scripts: scripts/reference/

Important local-build characteristics:

- Built on ARM64 Linux / Jetson Orin with conda-forge gcc 14; CUDA kernels built by nvcc with the system gcc 11 as host compiler.
- CUDA kernels target Orin sm_87. OpenGL GPU backend (Vulkan off).
- Orin-tuned: C/C++ compiled with `-mcpu=cortex-a78ae` (set in configure.sh CMAKE_C/CXX_FLAGS).
- Built against **OpenImageIO 3.1.13.1** and **fmt 12.1.0** compiled from source (the versions upstream
  5.3 pins), because Ubuntu 22.04-era OIIO 2.2 / fmt 8 are too old. Also OpenColorIO 2.5.0 and OpenEXR 3.1
  built from source; CPython 3.13 is external (uv).
- The OIIO 2.2 / fmt 8 compatibility shims from the 5.1/5.2 ports are dropped; the patchset only carries aarch64/Jetson build fixes.
- 5.3 renamed `WITH_CYCLES_EMBREE` to `WITH_EMBREE` (kept OFF).
- The extensions add-on needs `attrs`/`cattrs`; these plus the `requests` stack are installed into `app/5.3/scripts/modules`.
- Runtime package includes the installed Blender directory plus local shared-library/Python runtime pieces needed by this build.
- This is not an official Blender Foundation release.
