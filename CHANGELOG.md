## [1.0.5] - 2026-12-02

### Changed
- Updated README with full 9/9 platform install matrix and published updated software docs.

## [1.0.4] - 2026-12-02

### Added
- **Cross-Platform 9/9 Packaging (`Makefile`, `.github/workflows/ci.yml`)**:
  - Added Windows MinGW64 link flags (`-lstele`, `-Wl,--export-all-symbols`) and enabled Arch Linux (`pacman`), Windows (`winget` + Scoop), Android (`android-lib`), and iOS (`ios-lib` + SwiftPM XCFramework) packaging alongside `deb`, `apk`, `rpm`, `brew`, and `openbsd`.

### Changed
- **Portable `libstele/mk` Build Modernization (`Makefile`, `Doxyfile`, `.github/workflows/ci.yml`)**: Migrated to `include ttypt/include.mk` via Make search paths, dropped legacy `../mk` fallback, adopted `CFLAGS-LIB`/`CFLAGS-BIN` in `objects-set.mk`, updated `Doxyfile` `@INCLUDE` to `../libstele/mk/Doxyfile`, and added explicit `libstele` packaging dependencies in CI (`185003e`, `03da38a`, `e21aaea`, `42393ad`, `b6af636`).
- Removed `#ifdef __wasm__` guards around `bud_app_set_state()` in `on_equip_modal_close()` and `nd_equip_on_action()` (`include/nd/equip-ui.h`) to enable native client UI state updates alongside WASM.
- Stopped event propagation (`bud_event_stop_propagation()`) in `on_equip_modal_close()` (`include/nd/equip-ui.h`).
- Refactored stllog logging comments, removed add-prefix paths, and cleaned dependencies.

## [1.0.3]

- **Paper Doll UI Modal (`ux/equip_ui.c`, `<nd/equip-ui.h>`)**:
  - Implemented 4x5 paper doll modal overlay with interactive unequip triggers across all 9 body equipment slots.
  - Adopted universal `BUD_DEFINE_STATE` and `BUD_SLOT_CONTRIBUTE` for equipment UI slot registration.
- **Declarative BCP Protocol Integration (`<nd/equip-bcp.h>`)**:
  - Added declarative BCP unpacker for `ND_BCP_EQUIPMENT` frames into per-session `nd_equipment_state_t`.
  - Added canonical equipment slot descriptor table.
- **Two-Header Architecture (`<nd/equip-types.h>`)**:
  - Extracted `<nd/equip-types.h>` and removed `EQUIP_IMPL` preprocessor guards.
- **Documentation**:
  - Standardized README with man-src, art, and modder guide.

## [1.0.2]

- **The sibling `-I` lines are gone.** `CFLAGS += -I$(shell cd .. && pwd)/…`
  pointed at the axil-nd/nd sibling checkouts and only existed for a dev
  build: in CI those directories do not exist and every header comes from the
  installed packages named in `.github/workflows/ci.yml`. The build now
  resolves `<nd/…>` the way a packager sees it.
- **macOS: link with `-undefined dynamic_lookup`.** macOS `ld` rejects
  undefined symbols in a shared library, but `WARN` needs `stllog` — an
  engine-provided function pointer resolved at `dlopen` time (Linux allows
  this by default). `-undefined dynamic_lookup` is the Darwin equivalent, set
  as `LDFLAGS-libnd-equip-Darwin` so no other platform is affected.

## [1.0.0]

- **nd-equip is now an installable library rather than a build artifact of
  the engine.** It builds and installs exactly two files,
  `lib/libnd-equip.so` and `include/nd/equip.h`, following the same layout
  as `axil-tty` and `axil-auth`, and the same layout `nd-core` was converted
  to first. Previously `make` produced an `equip.so` named by the engine's
  `mods.load` and installed nothing. There is no `lib/nd-equip.so` symlink:
  `mods.load` names this module `libnd-equip`, the installed filename, and
  `module_load_path()` only appends `.so`.

- **The link line is libxylem plus libm.** `LDLIBS := -lxylem -lm`: `G()`
  resolves to `sqrt()`. `NEEDED` is `libxylem.so`, `libm.so.6` and
  `libc.so.6`.

- **Equip/unequip are declared in `<nd/equip.h>`.** `on_equip` /
  `on_unequip` are `XY_DECL`-only there — fired, but with no implementor
  anywhere the dispatch returns 0. This TU defines `ATTR_IMPL` (it
  `XY_IMPL`s `effect`) and manually re-declares the `attr_stat` / `mp_max` /
  `hp_max` names it calls but does not implement.

- **`stat` became `attr_stat`.** The bare name collides with libc's `stat(2)`.

- **The `equipper` table stores full structs.** `equipper_t` (9 unsigneds)
  is registered with `nd_len_reg`, so `hd_mod_open` opens the table with the
  registered value type instead of truncating to 4 bytes.

- **Dropped the `nd-mod.mk` dependency.** `nd-mod.mk` has now been deleted.
