# C9-Λ round 7: the core term and the scale (findings)

Date 2026-12-03. Preregistration:
[`2026-12-03-c9-lambda-round7-core-and-scale-preregistration.md`](2026-12-03-c9-lambda-round7-core-and-scale-preregistration.md).
Probe: `computations/qbeta/qbeta_c9_lambda_release_rule_probe.py` (`round7` block).
Lean: `QOU/Nuclear/NineStrandReleaseRule.lean` (`weight_eq_pow_of_mul`, `kWeight_unique`,
sorry-free, lean-direct exit 0). Scope (a). Nothing wired.

## 1. The core term is forced (derived, given the charge-resolved reading)

The pivot of U_q(sl₂) is K^{±1} (Kassel XIV.4.1, XIV.6.4; Andruskiewitsch–Natale §2.7).
`kWeight_unique` proves that a weight that is multiplicative over sectors, with
`q` on an up strand and `q⁻¹` on a down strand, is `kWeight`. So the core's
`q²` is not a choice, up to the global sign `q ↔ q⁻¹`.

## 2. The consistent functional has no `2 ln q`

One charge-resolved functional on all nine strands cancels the core `q²` against
the lepton K-weights (`uniform_release_eq_lepton_ratio`). The release is
`Λ·ln(t_L/t_Ω) = 1.575103·Λ` (R2). The `2 ln q` survives only in R1, which mixes
a charge-resolved core with a Markov-traced lepton.

## 3. Grid (Q_β error)

| Λ | R1 (mixed) | R2 (one functional) |
|---|---|---|
| m_e (the CAL-1 unit) | −86.37 % | **+2.88 %** |
| ruled unit m_e/(−ln τ_e) | −63.10 % | +178.53 % |
| 8G·m_e | **−0.12 %** | +653.89 % |
| E₀ order 0 | +11.66 % | +742.78 % |

R2 needs Λ/m_e = 0.97199.

## 4. Readings, and why neither is a derivation

- **(8G·m_e, R1)** is the original C9-Λ: a mixed functional, and a scale selected
  from a corpus menu (round 8G: p ≈ 0.2–2 %).
- **(m_e, R2)** pairs the one consistent functional (§2) with the bare CAL-1 unit.
  It was seen while drafting (disclosed in the preregistration), so it is post hoc.
  Λ = m_e has no anchor state: `anchor_release_ratio` would need a state of weight
  `e^{−1}`, and none is in the corpus.
- **Selection check.** Of the 36 cells (9 lepton rules × 4 scales), 2 are within 3 %
  and 3 within 10 %. Over a spread of about two decades, about 1.3 % of the log range
  falls within ±3 % per cell, so at least one hit in 36 is expected about 38 % of the
  time. Neither cell is evidence on its own.

## 5. What changed

- The core term is derived (§1), so the gap is not in the core.
- The only rule that is one functional (R2) puts the gap entirely into the scale:
  C9-Λ under R2 is the claim Λ = 0.972·m_e, against Λ = 7.34·m_e under R1.
- The open question narrows to which scale goes with R2, and whether R2's
  lepton bookkeeping is right. Bean-level follow-up; no row changes.
