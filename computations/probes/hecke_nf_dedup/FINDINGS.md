# Hecke normal-form deduplication of word searches: measured, verdict NO-GO for speed (2026-12-05)

Scope (a): scope-limited. Measured on this container, mpmath 40 dps, exact identification of words by the
faithful product of all irreps of H_n(q) (generic q); `measure.py`, output `dedup-measure.json`.

## Duplicates are real
Alphabet sigma_i^{+-1}, i < n-1 (the forward_only probes' alphabet). Distinct Hecke elements among all words of length <= L:

| n | L | words (cum.) | distinct elements | ratio |
|---|---|---|---|---|
| 3 | 4 | 341 | 115 | 0.34 |
| 3 | 5 | 1365 | 263 | 0.19 |
| 4 | 4 | 1555 | 469 | 0.30 |
| 5 | 4 | 4681 | 1143 | 0.24 |

The two-row quotient (convention D, y_(1^3)=0) gives identical counts at n<=5.
Preregistered P1 (ratio >= 0.9 at n=5) was WRONG: duplicates are plentiful, mostly sigma sigma^-1 cancellations and braid moves.

## But the speed gain is negligible
- Existing searches are tiny: forward_only_h4h5_probe 5.5 s, forward_only_ilp_probe 0.6 s, confinement_b3_enumeration_recheck 0.9 s wall.
- The O'Hara cost depends on letter positions, not on the Hecke element, so dedup applies only to the feasibility test, and the dedup key (a matrix product) costs about as much as the test it saves.
- Preregistered P2 (whole-search saving <= 1.3x) stands; stop rule (< 2x) triggered.

## Verdict
No Lean, no wiring: a speed-only change worth under 6 s per probe is not worth a new canonical-form code path and proof.
Revisit only if a search at n >= 6 or L >= 8 appears (word count grows 2(n-1) per letter, distinct elements far slower;
free-group reduction alone, `reduce_free`, already removes most of the gain and is used in chirality_psl2z_probe).
Cheaper, already-available alternative: free reduction plus prefix-tree product caching.
Note: the probe `confinement_b3_enumeration_recheck_probe.py` rewrites its tracked witness when run; I restored it.
