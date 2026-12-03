all := libnd-equip

LDLIBS-libnd-equip := -lxylem -lm

FOLDER := nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-equip-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-equip-Windows := -lstele
LDFLAGS-libnd-equip-Windows := -Wl,--export-all-symbols
-include ttypt/include.mk
