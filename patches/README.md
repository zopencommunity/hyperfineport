# hyperfineport patches

## zos.patch (auto-applied at clone)
- `[patch.crates-io]` overlays with `@RUST_OVERLAYS@` placeholders
  (rewritten by buildenv to the LoP overlay dir):
  - `libc` -> libc-zos (z/OS LE bindings)
  - `getrandom` -> getrandom4-zos 0.4.4 (rand 0.10 resolves getrandom 0.4)
  - `platform-info` -> platform-info-zos (utsname.domainname is a GNU
    extension missing on z/OS; excluded via cfg)
  - `terminal_size` -> terminal-size-zos stub (no ioctl(TIOCGWINSZ) on
    z/OS; indicatif progress bars fall back to default width)
- clap `wrap_help` feature removed (pulls terminal_size->rustix, which
  has no z/OS support)
- `#![feature(slice_as_chunks)]` added to src/main.rs (rustc 1.86-nightly
  vs edition-2024 idiom in src/command.rs)
- ryu added as a dependency and `Unit::format_value` /
  `format_change_from` / `format_factor_from` rewritten on top of it:
  the s390x-ibm-zos rustc 1.86 std PANICS in core::num::bignum
  (flt2dec) for `{:.N}` float formatting; ryu (already in the tree via
  serde_json) formats correctly (proven by --export-json).
