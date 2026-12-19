# ordering-cache.json is not stale; its producer is gone (bean qou-jtge)

Date: 2026-12-19. Branch `claude/ordering-cache-jtge-2026-12-19`.

## What the bean said

On 2026-08-16 the bean recorded that 9 of the 11 entries a fresh
`ordering_cache.py` run recomputes differ from the committed values. It also
recorded that deleting the file and re-running truncates it from 270 keys to 11.

## What was measured

1. **The 9-of-11 difference compares the committed cache with the fallback,
   not with a fresher search.** `_compute_ordering_rust` returns `None` here,
   so a re-run falls back to the sorted word `[1]*Z + [0]*N`. Of the 11 warm
   nuclei, exactly 2 are sorted in the cache: (1,2) is `pnn` and (2,1) is
   `ppn`. The other 9 are interleaved: (2,2) is `nppn` and (6,6) is
   `npnpnpnpnppn`. That accounts for the 9 exactly. Across all 270 entries,
   4 are sorted and 266 are not.
2. **The Rust ground-state search that wrote the cache cannot be reached.**
   - `crates/hecke-engine` builds `hecke-qvalues` cleanly
     (`cargo build --release --bin hecke-qvalues`, 2 m 18 s).
   - Its `main.rs` now takes a subcommand (`nucleus Z N`, `table`, ...).
     `compute_nucleus` calls it as `hecke-qvalues Z N`, which exits with
     `Unknown: Z`.
   - `hecke-qvalues nucleus Z N` prints a skein summary but no ordering.
   - The Python fallback inside `compute_nucleus` raises `OverflowError` on
     `float(markov_trace)` at A = 210 (83,127).

   So the committed file is the only record of those 266 searched orderings.
3. **Consumers.** One live consumer reads it: `hecke_core_legacy.py` line 947,
   in the Φ₁ path, through `get_ordering`. Two probes also read it for
   comparison: `probes/ground_state_ordering_a3_probe.py` and
   `probes/canonical_ordering_dof_probe.py`. Nothing in the cache moved, so
   none of their numbers move.

## The fix (no number changes)

`ordering_cache.py` no longer writes the sorted fallback back to the file.

- On a miss, `get_ordering` still returns the fallback, so callers see the
  same value as before. It no longer stores that value as though it were a
  searched ground state.
- `warm_cache` skips nuclei it cannot search and saves only when it adds a
  searched entry.
- New entries carry `"source": "rust-ground-state"`.

Checked:
- The file stays byte-identical, with 270 keys, after `get_ordering(3,40)`
  and after `warm_cache([(3,40),(1,2)])`.
- `get_ordering(6,6)` returns the cached `npnp...`.

## Still open

Restoring a ground-state search that the Rust engine can reach is a separate
task:
- either a `hecke-qvalues` subcommand that emits `ordering_par`,
- or a fix to `compute_nucleus`'s call convention.

Until one of these lands, the 266 searched orderings cannot be regenerated or
re-checked. Do not delete the file.
