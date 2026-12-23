import QOU.Transcendental.MathlibExt.MellinGrowth.RpowLeExp
import Mathlib.Analysis.MellinTransform

/-!
# Growth of a Mellin transform

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 norm_mellin_le
-/

set_option autoImplicit false

namespace MellinGrowth

open MeasureTheory Set Filter Topology

/-- **The Mellin transform of a function that decays exponentially grows at most like `exp(σ²/c)`** in the half plane `σ = Re s ≥ 0`. -/
theorem norm_mellin_le {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {f : ℝ → E} {c : ℝ}
    (hc : 0 < c) (hf : IntegrableOn (fun t : ℝ => Real.exp (c * t) * (t⁻¹ * ‖f t‖)) (Ioi 0))
    {s : ℂ} (hs : 0 ≤ s.re) :
    ‖mellin f s‖ ≤ (∫ t in Ioi (0 : ℝ), Real.exp (c * t) * (t⁻¹ * ‖f t‖))
      * Real.exp (s.re ^ 2 / c) := by
  rw [mellin, ← integral_mul_const]
  refine norm_integral_le_of_norm_le (hf.mul_const _) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  have ht : 0 < t := ht
  rw [norm_smul, Complex.norm_cpow_eq_rpow_re_of_pos ht, Complex.sub_re, Complex.one_re,
    Real.rpow_sub_one ht.ne', div_eq_mul_inv]
  have := rpow_le_exp hc ht hs
  calc t ^ s.re * t⁻¹ * ‖f t‖ = t ^ s.re * (t⁻¹ * ‖f t‖) := by ring
    _ ≤ (Real.exp (c * t) * Real.exp (s.re ^ 2 / c)) * (t⁻¹ * ‖f t‖) := by gcongr
    _ = _ := by ring

end MellinGrowth
