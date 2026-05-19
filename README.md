# Blender 4.5.9 for NVIDIA Jetson AGX Orin

Unofficial Jetson Orin / ARM64 Linux build metadata for Blender 4.5.9.

This branch intentionally does **not** contain Blender's full upstream Git history. It contains:

- a patchset against upstream Blender tag `v4.5.9`
- notes for the Jetson Orin build
- release links for the prebuilt binary package

Upstream source: https://projects.blender.org/blender/blender tag `v4.5.9`

## Target system

- NVIDIA Jetson AGX Orin / aarch64
- Ubuntu 22.04 / JetPack CUDA 12.6-era system
- CUDA Cycles target architecture: sm_87

## Binary release

See the GitHub Releases page for the matching tarball:

- `4.5.9-jetson-orin`

## Install/use

Download and extract the tarball, then run the included launcher:

```bash
tar --use-compress-program=unzstd -xf blender-4.5.9-jetson-orin-aarch64.tar.zst
./blender-4.5.9-jetson-orin/blender --version
./blender-4.5.9-jetson-orin/blender --background --factory-startup --python your_script.py
```

## Known limitations

This is an unofficial build. Some features were adjusted for Jetson/Ubuntu 22.04 library availability. See `BUILD_NOTES.md` and the patch file.
