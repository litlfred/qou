/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGaussian

/-!
# `lintegral_inv_dist`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_inv_dist`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- An inverse distance is a Gaussian integral: `∫ exp(−s² d²) ds = √π / d`. -/
theorem lintegral_inv_dist {d : ℝ} (hd : 0 < d) :
    ∫⁻ s : ℝ, ENNReal.ofReal (exp (-(s ^ 2 * d ^ 2))) = ENNReal.ofReal (√π / d) := by
  have := lintegral_gaussian (b := d ^ 2) (by positivity)
  rw [sqrt_div pi_pos.le, sqrt_sq hd.le] at this
  rw [← this]
  refine lintegral_congr fun s => ?_
  congr 2; ring

end MathlibExt.WatsonFCC
