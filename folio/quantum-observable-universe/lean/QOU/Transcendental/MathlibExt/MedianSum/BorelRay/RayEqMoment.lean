import QOU.Transcendental.MathlibExt.MedianSum.BorelRay.RayZeroEq

/-!
# The ray integral is a Borel–Laplace sum: `ray_eq_moment`

A step of `BorelRay`.

Archimedean step: T2 ray_eq_moment
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem ray_eq_moment {G : ℂ → ℂ} (hG : RayDecay G) (p : ℝ) (n : ℕ) {β : ℝ} (h1 : 0 < β)
    (h2 : β < Real.pi) : ray G (p + 1 - n) 0 β 0 = moment G p n := by
  rcases le_total β (Real.pi / 2) with h | h
  · exact ray_zero_eq hG _ h1 h (by linarith [Real.pi_pos])
  · exact (ray_zero_eq hG _ (by linarith [Real.pi_pos]) h h2).symm

end MathlibExt.MedianSum
