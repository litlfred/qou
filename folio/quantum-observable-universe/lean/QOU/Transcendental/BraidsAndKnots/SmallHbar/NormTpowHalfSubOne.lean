import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormMulSubOneLePrime
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 9 of 12: `norm_tpow_half_sub_one`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_tpow_half_sub_one
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Associator
open QOU.KZ.KZPentagon
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R] [NormOneClass R]

omit [NormOneClass R] in
theorem norm_tpow_half_sub_one (X : R) {a : ℝ} (hX : ‖X‖ ≤ a) (s : ℝ) (hs : |s| = Real.log 2) :
    ‖NormedSpace.exp ℝ (s • X) - 1‖ ≤ Real.exp (Real.log 2 * a) - 1 := by
  refine (norm_exp_sub_one_le _).trans ?_
  gcongr
  rw [norm_smul, Real.norm_eq_abs, hs]
  exact mul_le_mul_of_nonneg_left hX (Real.log_nonneg one_le_two)
end Associator
end QOU.KZ.SmallHbar
