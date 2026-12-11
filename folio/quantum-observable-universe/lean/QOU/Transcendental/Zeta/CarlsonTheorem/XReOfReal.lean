import QOU.Transcendental.Zeta.CarlsonTheorem.NormMLe
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 12 of 15: `X_re_ofReal`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 X_re_ofReal
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem X_re_ofReal {x : ℝ} (hx : 0 ≤ x) : (X x).re = (1 + x) * Real.log (1 + x) := by
  rw [X_re]
  simp only [ofReal_re, ofReal_im, zero_mul, sub_zero]
  rw [show (1 : ℂ) + x = ((1 + x : ℝ) : ℂ) by push_cast; ring, Complex.norm_of_nonneg (by linarith)]

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
