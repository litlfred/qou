import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.MulConst

/-!
# `AssociatorKZ`, step 4 of 13: `norm_kzΩ_le`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `norm_kzΩ_le`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- `‖Ω(s)‖ ≤ ‖A‖/a + ‖B‖/(1 − b)` for `0 < a < s < b < 1`. -/
theorem norm_kzΩ_le (A B : R) {a b s : ℝ} (ha : 0 < a) (hb : b < 1) (hs : s ∈ Ioo a b) :
    ‖kzΩ A B s‖ ≤ ‖A‖ / a + ‖B‖ / (1 - b) := by
  have hs0 : 0 < s := ha.trans hs.1
  have hs1 : s - 1 < 0 := by linarith [hs.2]
  unfold kzΩ
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_inv, abs_inv,
    abs_of_pos hs0, abs_of_neg hs1, div_eq_inv_mul, div_eq_inv_mul]
  gcongr
  all_goals linarith [hs.1, hs.2]

end QOU.KZ.AssociatorKZ
