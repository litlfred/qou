# convention-auditor — session log

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## Session log

One line per audit: what you measured, with which script, any TRAP added. Keep
under 200 lines — prune the log or split a section out, never the TRAPs.

- 2026-08-29 — re-measured post-`qou-961o`: bare `markovZ` 9, all D; found the
  `markovZC`/`markovZc` case collision and, under it, a docstring that agreed
  with the wrong name; fixed in #6015; split `q0-pin-migration.md` out.
- 2026-08-30 — live: value-audit 87 C / 348 D in `computations/`. TRAP: its
  "86 BLOCKING" over-states the DRAINABLE surface ~80× (subtracts only the
  1-entry comparison-ledger, not the 12 `blocked_on_rederivation` rows nor ~64
  deliberate-named). Safely-actionable C = ≤1, and that 1 is the forbidden
  z-swap on the cds1-blocked `qbeta_ck_cache.py`. Fixed one Λ-Cl₂ mislabel
  (`local-substrate-q.qa.json:1498`, `3Cl_2`→`2*Cl_2`). Never quote "BLOCKING".
- 2026-09-06 — `qou-htsi`: value 137 C / 26 → 0 BLOCKING by adjudication (0 of 26
  migratable — 12 comparisons, 14 `qou-cds1` C-frame ladder incl. the producer
  `qbeta_precision_ladder_n5`); Lean 24/3 → 23/0 (row-37 false positive +
  docstring-scoped `markov_parameter` ×2, NOT lean-verified — no oleans here);
  shape 13 actionable unchanged (no renames). Survey: C-dependence of closed
  gates is concentrated in the `c_k` arc. Taxonomy rows 37-38.
- 2026-09-01 — bean `t7qv`: split `functional-and-bond-topology.md` out — read
  it before touching Markov-vs-Plancherel (never transport a metallic result
  across that line), the chain/all-pairs bond builders (they disagree for every
  `A >= 3`, and the gap is the model's whole many-body content), the pn/ud
  colour split, or generator-assigned force channels. Every number is there.
