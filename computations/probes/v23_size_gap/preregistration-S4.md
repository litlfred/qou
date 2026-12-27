# Preregistration S4: the V(2)³ spin gap in the production bond's own normalisation (issue #14487)

Written 2026-12-15, before any run. Follows S1–S3 (`preregistration.md`, `RESULTS-S2-S3.md`). Owner ruling
2026-12-14: V(2)³ is read on spin; derive the size, no fitting. Coordinator ask the same night: lay out whether
production binding should switch its bond letter to V(2)³, and score any switch as a preregistered probe first.
Nothing is wired. Measured values are comparisons only and enter no argument or proof.

## What the code already does (read before this file was written, not a result)

The scored production binding (`arm_4`, `tetrahedral_3d_simplicial_binding.TetrahedralSimplicialEvaluator`) does
**not** use E₀ or the single-crossing p–n letter. Its pair weight is

    b_pair = m_e · (1 + q) / ħ_q³ · b₁,   b₁ = `b1_k2_markov`,

and b₁ is a slot-1 functional of the 6-strand word V(0)³ V(3)³ V(2)³ (two V³ nucleons joined by V(2)³, with
V(s) = σ_s σ_{s+1}⁻¹). So production already uses V(2)³ as its inter-nucleon letter, with unit m_e and the proved
1/ħ_q³ pole (A2 `LinearSpectralMeasure`). Its isospin split `w_like_over_pn` comes from j-parity channel weights
on V(0)³ V(2)³ V(3)³, not from the spin reading. The E₀ · log(tr_free/tr_atom) law with the
`bring_color_weighted` p–n letter (`binding_log_free_energy.py`) is a different, unscored arm.

## Questions

- **S4a (order of b₁).** The order in h = q − 1 of b₁(q) near q = 1. Prediction: order h⁴ (so b_pair is order h¹).
- **S4b (hybrid arm).** Apply the production unit U = m_e(1 + q)/ħ_q³, unchanged, to the spin-reading gap of S1–S2:
  gap = U · F · Δw with F = 5/4. Prediction: U·Δw → 2 m_e · 16/9 as q → 1 (order h⁰), and at q₀ the ¹⁴N gap is
  within a factor 5 of the comparison, either side. Also report the deuteron channel weight 0.0079585 times U.
- **S4c (consistency).** Report the ratio of the two units each row would need (¹⁴N, deuteron). A single derived
  unit cannot be chosen by these comparisons; if the two required units differ by more than 1.3×, record that
  no single normalisation fits both, exactly as S3 did for E₀.

## Checks (pass/fail, recorded before the run)

1. b₁(q)/h⁴ at q = 1 + 1/100, 1 + 1/200, 1 + 1/400 converges (successive differences shrink by ≈ 2×).
2. U·Δw at q = 1 + 1/400, from the exact S1 series, is within 2 % of 32 m_e/9.
3. The production b_pair at q₀ reproduces `TetrahedralSimplicialEvaluator(q₀, …).b_pair_mev` to 30 digits.
4. No measured value enters U, Δw, F or b₁ (grep the script: only m_e, as in production).

No unit is fitted, no producer changes, no paper block changes.
