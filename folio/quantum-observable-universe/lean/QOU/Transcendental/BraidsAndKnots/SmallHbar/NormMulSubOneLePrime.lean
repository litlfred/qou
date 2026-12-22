import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormSeriesHalfSubOne
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 8 of 12: `norm_mul_sub_one_le'`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_mul_sub_one_le'
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Banach
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

end Banach

section Associator

open QOU.KZ.KZPentagon

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R] [NormOneClass R]

omit [NormedAlgebra ℂ R] [CompleteSpace R] [NormOneClass R] in
theorem norm_mul_sub_one_le' {x y : R} {d e : ℝ} (hx : ‖x - 1‖ ≤ d) (hy : ‖y - 1‖ ≤ e) :
    ‖x * y - 1‖ ≤ (1 + d) * (1 + e) - 1 := by
  refine (norm_mul_sub_one_le x y).trans ?_
  have := norm_nonneg (x - 1); have := norm_nonneg (y - 1)
  nlinarith
end Associator
end QOU.KZ.SmallHbar
