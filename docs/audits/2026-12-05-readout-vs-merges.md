# Readout vs merges at q0: the merge count does not cap binding (qou-brng)

Owner card (2026-12-05, recommended "Bound readout by merges + 1", standing rule via coordinator): test whether a
reading-3 passer's readout `−ln r / ln 2` (r = τ(xK)/τ(x), proton pin) stays within one bit of its merge count.

## Result (computed, 40 digits; exploration, not proof)

* **False.** At A = 3, words with only 2 merges pass reading 3 at q0 and read 3.145 and 4.063 bits
  (excess 1.15 and 2.06 over the merge count), Schur–Weyl trace agreeing to 1e−40.
  Annealing with objective bits − merges (`anneal_seeded.py … excess`, lengths ≤ 120): best excess
  0.96 at A = 2, 2.06 at A = 3, ≥ 1.16 at A = 4 (short run). The excess grows with A and with word length.
* **Best readout found** (objective bits, any merge count): 2.96 (A = 2), 4.99 (A = 3), 7.07 (A = 4,
  word V9V8V1V4V2V5V7V9V5V0 with 8 merges, found by annealing from the core-extension passer V9V8V1V4V2V5V7V9V5,
  PR 11678). Close to, and at A = 4 just above, 2A − 1; so 2A − 1 is not a ceiling either.
  The classical ceiling 3A − 1 (5, 8, 11) was never approached.

So at q0 the merge count of the underlying permutation is not the binding variable: long words with
few merges read as much as short words with many. The classical log law (binding = merges · ln 2) holds only as
the q → 1 limit at fixed length (`StrandRoutingReductionBound.lean`, PR 11694). What does bound the readout over
all lengths remains open; the data put it between 2A − 1 and 3A − 1 bits.

Files: `computations/probes/readout_vs_merges/` (annealer, runs, 40-digit recheck + witness).
Annealing is a lower-bound search only. Ratio reported, never used to select physics (ruling B).
Nothing fitted; AME not read.

## Literature

* Markov/Jones trace and the classical limit: V. F. R. Jones, Ann. of Math. 126 (1987) 335–388.
* Classical log law and merge count: `docs/audits/2026-11-27-classical-log-binding-cycle-count.md` (PR 9467),
  `docs/audits/2026-12-04-strand-routing-many-body-merges.md`.
* Long-word counterexample at 6 merges and the positive-basis no-go: PR 11703.
