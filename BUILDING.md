# Building

The co-op mod is a set of patches on top of Unleashed Recompiled. Building it needs your own game files, just like building Unleashed Recompiled itself.

## 1. Get the source and apply the patches

```sh
git clone --recursive https://github.com/hedge-dev/UnleashedRecomp.git
cd UnleashedRecomp
git checkout cf829a9            # "Update username in credits (#1770)"
git submodule update --init --recursive

git am /path/to/this-repo/patches/UnleashedRecomp/*.patch
git -C thirdparty/plume am /path/to/this-repo/patches/plume/*.patch
```

(Patch 0002 points the `thirdparty/plume` submodule at the commit from the plume patch. Your copy of that commit gets a different id, so `git status` will show plume as modified. That's expected, and the build uses the patched plume.)

Then follow Unleashed Recompiled's [BUILDING.md](https://github.com/hedge-dev/UnleashedRecomp/blob/main/docs/BUILDING.md) to put `default.xex`, `default.xexp` and `shader.ar` in `UnleashedRecompLib/private`.

## 2a. Build on Windows (the usual way)

Use Unleashed Recompiled's normal Visual Studio / clang-cl setup. The co-op code is plain C++ and builds with it. The co-op features live in `UnleashedRecomp/coop/`.

## 2b. Cross-build from Linux (how the release was made)

The release exe was cross-compiled on Linux with [llvm-mingw](https://github.com/mstorsjo/llvm-mingw), Vulkan only:

1. **Build the code generators for the host:** XenonRecomp, XenosRecomp, x_decompress, file_to_c, fshasher and bc_diff from `tools/`. XenonRecomp needs `XENON_RECOMP_CONFIG_FILE_PATH` and `XENON_RECOMP_HEADER_FILE_PATH` defined. XenosRecomp needs `XENOS_RECOMP_INPUT`, `XENOS_RECOMP_OUTPUT`, `XENOS_RECOMP_INCLUDE_INPUT` and `UNLEASHED_RECOMP`, the same values `UnleashedRecompLib/CMakeLists.txt` uses.
2. **Build freetype and curl** (curl with schannel) statically for `x86_64-w64-mingw32`, into a prefix.
3. **Add a few MinGW compatibility shims** to the llvm-mingw sysroot. These are case-sensitive file names:
   - `include/Windows.h` → `windows.h`
   - `include/ShlObj_core.h` → `shlobj.h`
   - `lib/libShcore.a` → `libshcore.a`
   - `lib/libSynchronization.a` → `libsynchronization.a`
4. **Patch the fmt copy in XenonRecomp:** add `#include <cstdlib>` to `tools/XenonRecomp/thirdparty/fmt/include/fmt/format.h`.
5. **Configure and build:**

```sh
cmake -S . -B build-win -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_TOOLCHAIN_FILE=/path/to/mingw-toolchain.cmake \
  -DCMAKE_PREFIX_PATH=/path/to/prefix \
  -DUNLEASHED_RECOMP_HOST_TOOLS=/path/to/host-tools-build/tools \
  -DPLUME_NO_D3D12=ON -DUNLEASHED_RECOMP_D3D12=OFF -DD3D12_AGILITY_SDK_ENABLED=OFF
ninja -C build-win UnleashedRecomp
```

`VCPKG_ROOT` must be set (any path) even though vcpkg isn't used.
