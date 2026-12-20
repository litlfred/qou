<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Ground-state term symbols Z = 1..36: findings (bean qou-zf2b)

Preregistration: `2026-12-19-ground-state-terms-preregistration.md` (pushed before the NIST fetch). Probe `computations/probes/ground_state_terms_probe.py`, output `ground_state_terms.out.json`, data `computations/data/nist-ground-levels/neutral-ground-levels.tsv` (NIST ASD ionization-energy table, fetched 2026-12-19). Scope (a); nothing wired.

## Result
P1 pass: 34 of 36 ground levels agree with NIST. P2 pass: the two misses are exactly Cr (Z = 24) and Cu (Z = 29), as preregistered. The Madelung filling gives 3d4 4s2 (5D0) and 3d9 4s2 (2D5/2); NIST has 7S and 2S (observed configurations 3d5 4s1 and 3d10 4s1). The rule contains no selection by element and no fitted parameter; the observed configurations were not used as input.

## Limits
- NIST's table omits J for most of its ground levels (it prints for example `3P` for oxygen), so J was compared only for the 11 entries that carry it (all agreed); the other 25 are a term-symbol (2S+1, L) comparison.
- The Cr and Cu misses are not derived here. Why the half-filled and filled 3d shell wins over the 4s occupation is exchange-energy physics the corpus does not supply; this probe only reports that the filling rule fails exactly there.
- Z beyond 36 not tested (the rule needs 4d, 5s, and later f shells, with more known exceptions).
