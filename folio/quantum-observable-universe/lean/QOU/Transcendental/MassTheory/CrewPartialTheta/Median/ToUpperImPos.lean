import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.ToUpperIm

/-!
# Resurgence of partial theta series: the median sum is the partial theta series: `toUpper_im_pos`

A step of `Median`.

Archimedean step: T2 toUpper_im_pos
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem toUpper_im_pos {b : ℕ} (hb : 0 < b) {x : ℂ} (hx : 0 < x.re) : 0 < (toUpper b x).im := by
  have h0 : 0 < ‖x‖ := norm_pos_iff.2 fun h => by simp [h] at hx
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have := Real.pi_pos
  rw [toUpper_im]; positivity

end MathlibExt.PartialTheta
