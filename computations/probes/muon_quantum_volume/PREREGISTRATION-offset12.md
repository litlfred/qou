# Pre-registration: can an energy readout produce the proton offset 12? (2026-12-07)

Owner card 19:17Z, "All three, in that order" (second item: the proton 12). Bean `qou-694w`
(derivation of 12, 2 and q⁻³). Nothing is wired; no measured value enters a proof. No number
has been computed for this question before this file.

## Corpus and literature

- 2026-11-29 route 3 (`docs/audits/2026-11-29-closing-the-muon-carrier-gap.md`): lifts
  12 → 2·S(q) with S(1) = 6 ([3]_q!, [3]_q!/q³, F_Bor) move q₀ by 10³–10⁵ times the gap; a lift
  must vanish through h⁴.
- PR #11735 (μ–p no-go) covers dressings of 6 and F_Bor.
- Today (`energyReadout_quadratic`): for Q = V + c₁ħ + c₂ħ², the energy readout gives
  E[Q]/ħ² = V/ħ² − c₂. **A constant offset in an X/ħ² formula is exactly what an energy
  readout makes from a second-order coefficient.** This is the new idea tested here.

## Candidates (fixed now)

Pin object G(q) = 2·V(q)·F_Bor(q), F_Bor = |tr_M(β_Bor)|·[3]_q!/q³ as in production. Energy pin:
m_p/m_e = E[G]/ħ_q², E[G] = G − ħ_q·∂_{ħ_q}G, with no fitted constant.

- **G_cl:** V = Vol(4₁).
- **G_q:** V = Q_J(q) (the quantum volume of `PREREGISTRATION.md`).

Measured quantity, at the production q₀ (no new solve): the effective offset
c_eff = 2·Vol·F_Bor/ħ_q² − E[G]/ħ_q², i.e. what the energy pin puts where production has 12.
Then, as a second step, solve the energy pin for its own q₀ and evaluate the muon relation there.

## Predictions

- **O1 (sign and size, by hand).** Write G = g₀ + g₁ħ + g₂ħ² + …; then
  2Vol·F/ħ² − E[G]/ħ² = (g₁/ħ + 2g₂ + 3g₃ħ + …) for G_cl. F_Bor changes at first order in ħ, so
  g₁ ≠ 0 and c_eff is dominated by g₁/ħ, of size tens to hundreds, not 12. Prediction: c_eff
  is not within 1 % of 12 for either candidate.
- **O2.** Consequently the energy pin's own q₀ moves by far more than the 11.6 ppb gap, and the
  muon residual there is above 10⁻⁴.

## Bar

- **Derives the 12:** |c_eff − 12| ≤ 0.12 (1 %).
- **Closes the gap:** the energy pin's muon residual ≤ 2.112 × 10⁻⁷.

Predicted: both fail. A failure is scope (a), for these two G only.
