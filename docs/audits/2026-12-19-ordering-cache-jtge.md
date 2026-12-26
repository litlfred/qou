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

## Can the search be restored? (follow-up, same day)

There is no ordering search left in `crates/hecke-engine` to add a print flag
to. Its `main.rs` and every `src/bin/*` have no `ordering_par`, no ground-state
search and no history of one in the reachable commits. So I tested whether the
corpus's own functional reproduces the cache:
[`probes/ordering_cache_reproduction_probe.py`](../../computations/probes/ordering_cache_reproduction_probe.py).
It uses mpmath at 40 dps, the proton q0 and convention D. The hypotheses were
fixed in its docstring before the full run.

- **H1 holds.** All 15 cached orderings with A ≤ 16 are exhaustive argmins of
  the bare nucleon-chain Φ_nuc. Where Z = N the minimum is a tied pair, and
  the cache holds one member of it. Convention C gives the same argmins at
  this size.
- **H2 fails above A ≈ 22.** Only 23 of 270 entries are even local minima
  under single p↔n swaps. The first one that is not is (11,12), A = 23, where
  one swap lowers Φ_nuc by 0.049. The largest drop is 0.887. Every entry with
  A ≥ 25 can be improved by a single swap. Under convention C it is worse:
  17 of 270.

So the old search was exhaustive, or close to it, for light nuclei and then
switched to an interleave-plus-tail pattern. That pattern is not the Φ_nuc
ground state under the live convention. `hecke_core_legacy`'s Φ₁ path serves
these heavy entries as "ground state".

What remains open for the bean:
- whether that path should use them;
- what search should replace them, for example the exhaustive argmin up to
  some A followed by a verified local search.

This is a modelling question about `prop:ground-state-ordering`. It is not a
hygiene fix, so it goes to the owner.

## Owner ruling and the replacement (2026-12-19)

The owner chose "Replace with a verified search" on the decision card.

The search is exact, not a local descent. The transfer factors commute
(`QOU.MassTheory.TransferFactorCommute`), so the Phi_nuc term at a strand
depends only on its own type and on how many protons and neutrons stand to
its right. A word is then a monotone lattice path from (Z, N) to (0, 0), and
the minimum of Phi_nuc over all C(A, Z) words is a shortest path on the
(Z+1) x (N+1) grid. `computations/ordering_ground_state_dp.py` computes it in
O(Z N) steps at 40 dps, proton q0, convention D.

- **Check:** the DP minimum equals the exhaustive minimum for all 88 nuclei
  with A <= 12 (`--check`).
- **Ties:** where both branches agree to 1e-25, the DP takes p. That rule
  reproduces all 23 old entries that were already minima, 10 of which have a
  tie on their path. 14 of the 270 new entries carry `tied: true`.
- **Rebuild:** 247 of the 270 orderings change (`--rebuild`). These are every
  entry from A = 23 up; the 23 entries below that are unchanged. The largest
  Phi_nuc drop is 10.76.
- **Shape:** the heavy ground states are a neutron block, then an alternating
  pn stretch, then a proton block. The old words were an alternating stretch
  followed by a neutron tail. For example, at (26, 30) the new word is 13 n,
  then alternating, then 9 p.
- **Old file:** kept byte-identical in fsh-guts at
  `retired-witnesses/ordering-cache-rust-2026-12-19/ordering-cache.json`
  (commit ecba1ee669 on `cat/cat-harness/fsh-guts`).
- **Producer:** `ordering_cache.get_ordering` now computes and stores the DP
  result for an uncached nucleus. The sorted pp...nn fallback is no longer
  served.

What moves downstream: the only reader is `hecke_core_legacy._phi1_nuclear`,
through `q_value_beta`, and nothing in the repository calls `q_value_beta`.
Of the 8 beta pairs whose parent and daughter are both in the cache, 6 move.
For example, (27, 33) goes from 0.2308 to 0.0946 MeV and (39, 51) from 0.1121
to 0.0012 MeV. No witness and no content block quotes these values.
