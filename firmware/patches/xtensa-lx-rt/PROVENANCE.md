# Provenance of this copy of xtensa-lx-rt

This file, and the two licence files beside it, are Rotorscope's additions; everything else is
the crates.io release with one file changed. The full description and the reasons are in
[`../README.md`](../README.md).

| | |
|---|---|
| Crate | `xtensa-lx-rt` 0.23.0, from crates.io |
| crates.io checksum (SHA-256 of the `.crate`) | `07933551193a68b5b0a94a7c428e9626adb559661e0f4b048ac5ec1fa4bed334` |
| Upstream source | `https://github.com/esp-rs/esp-hal`, folder `xtensa-lx-rt`, commit `160b10794227eb84805b8676fe188c1110801e9d` (from the release's `.cargo_vcs_info.json`) |
| Licence | MIT OR Apache-2.0 (the crate's `Cargo.toml`) |
| Changed file | `src/lib.rs`: `Reset` is one `global_asm!` block instead of three |
| Where the change comes from | xtensa-lx-rt 0.24.0, which has the same fix |
| Removed from the release | `.cargo_vcs_info.json`, `Cargo.lock` (and the registry's `.cargo-ok`) |

Every changed spot is marked `ROTORSCOPE PATCH`. `LICENSE-MIT` and `LICENSE-APACHE` are the
esp-hal repository's own, the same two files as in `../esp-radio/` (its `PROVENANCE.md` gives
their checksums and source).
