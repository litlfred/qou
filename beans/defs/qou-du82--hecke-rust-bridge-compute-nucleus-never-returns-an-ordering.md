---
# qou-du82
$schema: bean/1.0.0
title: hecke_rust_bridge.compute_nucleus never returns an ordering, so ordering_cache falls back to SORTED for every uncached nucleus
status: in-progress
type: bug
priority: normal
created_at: 2026-12-19T17:50:00Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-5vkl
---

Found while working qou-jtge (2026-12-19, thread "Re-home orphan beans"). Measured on origin/main.

`ordering_cache.get_ordering` and `warm_cache` use `hecke_rust_bridge.compute_nucleus` for any (Z, N) missing from `ordering-cache.json`. That route never yields an ordering, for three independent reasons:

1. **Wrong CLI.** The bridge runs `hecke-qvalues <p> <n>`. The binary (crates/hecke-engine/src/main.rs, built with `cargo build --release --bin hecke-qvalues`) expects a subcommand (`nucleus Z N`, `table`, ...), so it prints `Unknown: <p>` and exits 1.
2. **No ordering in the output.** Even `nucleus Z N` prints a text summary with no `ordering_par` and no JSON. No subcommand in the binary emits `ordering_par`.
3. **The Python fallback is unusable.** `HeckeEngine.ground_state_ordering` returns the right thing, but the bridge stores it under `ordering`, while ordering_cache reads `ordering_par`. Its `float(markov_trace(...))` also raises OverflowError from A ≈ 210.

Net effect: every nucleus not in the cache gets `[1]*Z + [0]*N` (sorted). That is the ordering `ground_state_ordering_a3_probe` already reports as "rust path absent". Consumer: `hecke_core_legacy.compute_phi1` (and its `ordering_par` read at line 991).

The obvious fix is to have the bridge call `HeckeEngine.ground_state_ordering` and return `ordering_par`. That changes the ordering, and so `phi1`, for every uncached nucleus. It is a production-compute change, so it needs the owner per ask-owner-before-changing. Before proposing it, measure which (Z, N) the consumers actually request that the cache lacks.

## 2026-12-26 filed on the beans branch (swarm manager, for thread "Re-home orphan beans")
Copied from commit d4df2e2b10 on branch claude/project-thread-oxpq5p, which could not push here. Since this bean was written, PR #17241 (merged 2026-12-22, see qou-jtge) stopped the sorted fallback from being cached, so a re-run can no longer overwrite the file. The bridge defect itself (wrong CLI, no `ordering_par` emitted, `ordering` vs `ordering_par` key mismatch) is not known to be fixed. Re-check against origin/main before working it.

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.
