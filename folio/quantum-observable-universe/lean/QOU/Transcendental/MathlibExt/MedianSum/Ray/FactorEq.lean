import QOU.Transcendental.MathlibExt.MedianSum.Ray.OneLeOfReNonpos

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `factor_eq`

A step of `Ray`.

Archimedean step: T2 factor_eq
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem factor_eq (w : ℂ) (x β : ℝ) :
    1 - w * exp (-(x + β * I)) = 1 - (w * exp (-(β * I))) * (Real.exp (-x) : ℝ) := by
  rw [ofReal_exp, mul_assoc, ← exp_add]; push_cast; ring_nf

end MathlibExt.MedianSum
