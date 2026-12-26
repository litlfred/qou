import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# `heat_aux`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 heat_aux
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory Set Real

theorem heat_aux {p s a t : ℝ} (ht : t ∈ Ioi (0 : ℝ)) :
    (|-p| * t ^ (-p - 1)) • ((t ^ (-p)) ^ (s - 1) * exp (-(a * t ^ (-p))))
      = |p| * (t ^ (-(s * p) - 1) * exp (-(a * t ^ (-p)))) := by
  have ht : 0 < t := ht
  rw [← rpow_mul ht.le, smul_eq_mul, abs_neg]
  have : t ^ (-(s * p) - 1) = t ^ (-p - 1) * t ^ (-p * (s - 1)) := by
    rw [← rpow_add ht]; congr 1; ring
  rw [this]; ring

end LatticeGreenDecay
