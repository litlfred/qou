import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.RingOne

/-!
# The winding number on a disc with finitely many punctures: `norm_ring_sub`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 norm_ring_sub
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma norm_ring_sub {z : ℂ} {r : ℝ} (hr : 0 ≤ r) (s : ℝ) : ‖ring z r s - z‖ = r := by
  rw [ring, add_sub_cancel_left, norm_mul, Circle.norm_coe, mul_one, Complex.norm_real,
    Real.norm_of_nonneg hr]

end MathlibExt.KhesinClosed
