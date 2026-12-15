# V(2)³ size probe: S4 results (production normalisation)

Preregistration: `preregistration-S4.md` (commit 5adf9180d, pushed before the run). Script `s4_production_unit.py`,
output `s4-production-unit.result.json`. Measured values appear only in the comparison column.

## The premise that changed

The scored production binding (`arm_4`, `TetrahedralSimplicialEvaluator`) already joins two V³ nucleons by
V(2)³: its pair weight is b_pair = m_e (1+q)/ħ_q³ · b₁, with b₁ = `b1_k2_markov` the slot-1 functional of
V(0)³ V(3)³ V(2)³. It uses neither E₀ nor the single-crossing p–n letter. Those belong to the E₀ · log(tr_free/tr_atom)
arm (`binding_log_free_energy.py`), which is not the scored row. The isospin split in production
(`w_like_over_pn` = 0.7881 at q₀) comes from j-parity channel weights, not from the spin reading.

## Checks

| # | check | result |
|---|---|---|
| 1 | b₁/h⁴ converges (h = 1/100, 1/200, 1/400: 16.316, 16.472, 16.553; differences shrink 1.94×) | PASS: b₁ is order h⁴, so b_pair is order h |
| 2 | U·Δw at h = 1/400 within 2 % of 32 m_e/9 | **FAIL as written** (1.8716 vs 1.8169, 3.0 %). The limit is right: U·Δw = m_e(1+q)q³(16/9 + (136/9)h + …), and the first-order correction is ≈ 12h = 3 % at h = 1/400. The preregistered tolerance was too tight. |
| 3 | probe b_pair at q₀ equals production `b_pair_mev` to 30 digits | PASS (2.27828018651 MeV) |
| 4 | no measured value in U, Δw, F, b₁ | PASS (m_e only, as in production) |

## Hybrid arm: spin-reading gap in the production unit

U(q₀) = m_e(1+q₀)/ħ_q³ = 1108.45 MeV. The 1/ħ_q³ pole cancels the h³ of Δw, so U·Δw is order h⁰.

| row | prediction | comparison | ratio |
|---|---|---|---|
| ¹⁴N T=1 − T=0, U · (5/4) · Δw(q₀) | 6.222 MeV | 2.313 MeV | 2.69× over |
| deuteron (S=1,T=0) channel weight · U | 8.822 MeV | 2.2246 MeV | 3.97× over |

Required units: 412.0 MeV (¹⁴N) and 279.5 MeV (deuteron), a factor 1.47 apart, so no single normalisation
fits both (preregistered threshold 1.3×). Neither is chosen.

## Reading

- With E₀ the spin gap is 97× short; with the unit production already uses for its V(2)³ bond it is 2.7× over.
  The shortfall was a unit mismatch between two arms, not a property of V(2)³.
- "Switch production to V(2)³" is therefore already true of the scored arm. The open question is the isospin split
  inside it: production's j-parity split is order h⁰ (like/pn → 0.80 as q → 1); the spin reading puts the split in
  Pauli antisymmetry plus an order-h³ letter term.
- Nothing is wired; no producer, paper block or scored row changes.
