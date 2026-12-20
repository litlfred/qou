import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.InfCasoratianBracketNeZeroImag

/-!
# `C1ConnectionAnalyticDischarge`, step 26 of 33: `c1EntryHolomorphic_deck_symm`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c1EntryHolomorphic_deck_symm
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Holomorphic Cramér numerator
`F(t, T, z) = t G_t(P² z) H_T(z⁻¹) - (T / z) G_t(z) H_T((P² z)⁻¹)` on `ball 0 (P²)⁻¹ \ {0}`. -/
noncomputable def c1EntryBracket (P : ℝ) (t TT z : ℂ) : ℂ :=
  let p : ℂ := ((P ^ 2 : ℝ) : ℂ)
  let q : ℂ := ((P ^ 4 : ℝ) : ℂ)
  t * zeroSideSeries p q t (p * z) * infSideSeries p TT z⁻¹ -
    (TT / z) * zeroSideSeries p q t z * infSideSeries p TT (p * z)⁻¹

/-- Holomorphic reduced connection entry `Φ(t_row, TT, z) = F(t_row, TT, z) / B₀(z)` on
`Metric.ball 0 (P ^ 2)⁻¹ \ {0}`. -/
noncomputable def c1EntryHolomorphic (P : ℝ) (t₁ t₂ tRow TT z : ℂ) : ℂ :=
  c1EntryBracket P tRow TT z / zeroCasoratianBracket P t₁ t₂ z

/-- Deck symmetry `Φ(tRow, -TT, -z) = Φ(tRow, TT, z)`. -/
theorem c1EntryHolomorphic_deck_symm (P : ℝ) (t₁ t₂ tRow TT z : ℂ) :
    c1EntryHolomorphic P t₁ t₂ tRow (-TT) (-z) = c1EntryHolomorphic P t₁ t₂ tRow TT z := by
  unfold c1EntryHolomorphic c1EntryBracket
  dsimp only
  have hpz : ((P ^ 2 : ℝ) : ℂ) * (-z) = -(((P ^ 2 : ℝ) : ℂ) * z) := mul_neg _ _
  rw [hpz, inv_neg, inv_neg, zeroSideSeries_neg, zeroSideSeries_neg,
    infSideSeries_neg_T, infSideSeries_neg_T, neg_div_neg_eq, zeroCasoratianBracket_neg]

end QOU.QBeta.C1Analytic
