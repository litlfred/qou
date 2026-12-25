import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormInverseSubOneLe
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 3 of 12: `norm_mul_sub_one_le`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_mul_sub_one_le
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Banach
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [NormedAlgebra ℝ R] [CompleteSpace R] in
/-- `‖xy − 1‖ ≤ ‖x − 1‖ + ‖y − 1‖ + ‖x − 1‖‖y − 1‖`. -/
theorem norm_mul_sub_one_le (x y : R) :
    ‖x * y - 1‖ ≤ (1 + ‖x - 1‖) * (1 + ‖y - 1‖) - 1 := by
  have e : x * y - 1 = (x - 1) * (y - 1) + (x - 1) + (y - 1) := by noncomm_ring
  rw [e]
  calc ‖(x - 1) * (y - 1) + (x - 1) + (y - 1)‖
      ≤ ‖x - 1‖ * ‖y - 1‖ + ‖x - 1‖ + ‖y - 1‖ := by
        refine (norm_add_le _ _).trans (add_le_add_right ((norm_add_le _ _).trans
          (add_le_add_right (norm_mul_le _ _) _)) _)
    _ = _ := by ring
end Banach
end QOU.KZ.SmallHbar
