# Pre-registration B: centre split on the muon and tau words and at n = 4

Written 2026-12-03 before `lepton_charge_channel_words_probe.py` was written or run.
Owner chose "Test more words first" (card, 14:11Z) after FINDINGS.md (electron at n = 3:
vertex F2 = 0 at every q). Same construction as PREREGISTRATION.md; nothing re-chosen.

## Words (from `knot-particle-dictionary-table1-data.md`, primary three-strand lepton words)

- electron `σ₀σ₁σ₀`, muon `σ₀⁴σ₁⁻¹`, tau `σ₀⁶σ₁⁻¹` (all in `B₃`).

## Cases

1. n = 3, photon on `(σ₀, σ₁)`: muon and tau.
2. n = 4, the three words included in `H₄(q)` (no `σ₂` letter), photon on `(σ₀, σ₁)` and,
   separately, on `(σ₁, σ₂)`. Centre of `H₄(q)`, convention-D weights
   `y_λ = dim_q W_λ / [2]^4` (zero for three or more rows).

Blocks from Young's seminormal form (checked: Hecke and braid relations exact).

## Predictions

1. Muon and tau at n = 3: vertex F2 ≠ 0. That is, I expect the electron result to be special
   to the electron word, not a rule for leptons.
2. Electron at n = 4, photon on `(σ₀, σ₁)`: the trace values tr(eX) are unchanged from
   n = 3 (Markov property), but the centre of `H₄` is different, so I expect vertex F2 ≠ 0.
   If so, "central" is not a stable criterion across the tower.
3. Single-letter channels stay non-central (F2 ≠ 0) in every case.

If prediction 1 or 2 fails (F2_V = 0 again), that is evidence for a rule. Every number is
recorded; no word is dropped and no second construction is tried.
