#!/usr/bin/env bash
# Build + install Blender 5.2.2; build-time tools (makesdna etc.) need these libs at run time.
D=/home/bluevisor/Developer
export LD_LIBRARY_PATH=$D/oiio-v3.1.13.1-install/lib:$D/fmt-12.1.0-install/lib:$D/opencolorio-v2.5.0-install/lib:$D/openexr-v3.1.13-install/lib:$D/blender-local-deps/usr/lib/aarch64-linux-gnu:$D/blender-local-deps/lib
cd "$(dirname "$0")" && exec make "$@"
