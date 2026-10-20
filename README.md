# Blender 5.2.2 for NVIDIA Jetson AGX Orin

Unofficial Jetson Orin / ARM64 Linux build metadata for Blender 5.2.2.

This branch intentionally does **not** contain Blender's full upstream Git history. It contains:

- a patchset against upstream Blender tag `v5.2.2`
- notes for the Jetson Orin build
- reference configure/build scripts (absolute paths from the build machine)
- release links for the prebuilt binary package

Upstream source: https://projects.blender.org/blender/blender tag `v5.2.2`

## Target system

- NVIDIA Jetson AGX Orin / aarch64
- Ubuntu 22.04 / JetPack CUDA 12.6-era system
- CUDA Cycles target architecture: sm_87

## Binary release

See the GitHub Releases page for the matching tarball:

- `5.2.2-jetson-orin`

## Install/use

Download and extract the tarball, then run the included launcher:

```bash
tar --use-compress-program=unzstd -xf blender-5.2.2-jetson-orin-aarch64.tar.zst
./blender-5.2.2-jetson-orin/blender --version
./blender-5.2.2-jetson-orin/blender --background --factory-startup --python your_script.py
```

## Known limitations

This is an unofficial build. Some features were adjusted for Jetson/Ubuntu 22.04 library availability
(no OptiX, OSL, Embree, OpenVDB, OpenImageDenoise, USD, FFmpeg or audio). See `BUILD_NOTES.md` and the patch file.
