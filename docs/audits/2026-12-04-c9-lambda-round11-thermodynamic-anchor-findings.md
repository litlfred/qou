# C9-Λ round 11: derive the anchor factor D (findings)

Date 2026-12-04. Preregistration:
[`2026-12-04-c9-lambda-round11-thermodynamic-anchor-preregistration.md`](2026-12-04-c9-lambda-round11-thermodynamic-anchor-preregistration.md)
(commit `2c41126a1`, pushed before computing). Probe block `round11`; witness
`qbeta-c9-lambda-release-rule.witness.json`. Proton pin, 50 digits. Readings only.

## Result

P0 holds: **0 of 12 cells lie within 10 %**. The chance that at least one would land there
by luck is 29 %. The identity S = ln Z + ⟨h⟩ checks to 10⁻⁵¹ in every state.

Targets: ln D = 1.0288 (R2), ln D = 0.1363 (R1).

| state | Z | S | ⟨h⟩ | S under R2 | S under R1 | ⟨h⟩ under R1 |
|---|---|---|---|---|---|---|
| spin ½ | 2.0109 | 0.6877 | −0.01085 | +49.6 % | −80.2 % | +1157 % |
| full 3-strand | 8.1315 | 2.0632 | −0.03254 | −50.1 % | −93.4 % | +319 % |
| spin 3/2 | 4.1097 | 1.3596 | −0.05377 | −24.3 % | −90.0 % | +153 % |

The mean-energy cells under R2 miss by +1800 % to +9400 % and are left out of the table.
All 12 cells are in the witness.

## Reading

- **The entropy is almost exactly ln(dimension)**, and so almost repeats the round-10
  free-energy cells. At q₀ the K-weighting is nearly flat: ⟨h⟩ is only 1 to 5 % of S.
  Entropy, free energy and log-dimension therefore cannot be told apart at this
  temperature. None of them gives 1.029 under R2: the targets lie between ln 2 and ln 4.
- **The mean energy is about ten times too small for R1.** ⟨h⟩ is of order ln q·tanh(ln q)
  per strand, 0.011 to 0.054. R1 needs 0.136. The preregistration flagged E as the cell to
  watch for R1, and it misses by a factor of 2.5 to 12.
- **What the K-weighted Gibbs state of the electron's own space cannot supply.** At β = 1
  in modular units it does not produce the needed anchor under either rule. Any fix would
  need a different β, which is the very quantity being derived, or a different state.

## Status after rounds 6 to 11

Every derived route tried misses by 24 % or more:

- release rules (R1, R2, 7 others);
- charge-sector anchors and their tower and q-dimension variants;
- statistical-dimension, entropy and mean-energy clocks.

The best principled cells are −24.3 % (R2, spin-3/2 entropy) and −26.4 % (R2, index of
spin ½). The 8G·m_e backup (R1, −0.12 %) stays a labelled backup, not derived. No Lean
this round; the anchor identity used is the sorry-free `anchor_release_ratio`.
