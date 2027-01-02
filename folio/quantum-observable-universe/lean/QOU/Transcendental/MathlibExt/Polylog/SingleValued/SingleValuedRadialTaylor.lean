import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogExpNeg
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CoeffRadialPolyOdd
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.IsLittleOPuncturedOfEven
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogLeft

/-!
# `SingleValued`, `singleValued_radial_taylor`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 singleValued_radial_taylor
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- `D_n` has a Taylor expansion of order `n` across the unit circle along every ray. -/
theorem singleValued_radial_taylor (n : ℕ) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) :
    (fun t : ℝ => singleValued n (Complex.exp t * u) - (radialPoly n (ramakrishnanCoeff n) u).eval t) =o[𝓝[≠] 0] fun t : ℝ => t ^ n := by
  refine isLittleO_punctured_of_even (fun t => reflectedPolylog_exp_neg n _ hu t)
    (MathlibExt.eval_neg_of_odd_coeff fun k hk => coeff_radialPoly_ramakrishnanCoeff_odd n hu h1 hk) ?_
  refine (correctedPolylog_radial_taylor n (ramakrishnanCoeff n) hu h1).congr' ?_ EventuallyEq.rfl
  filter_upwards [self_mem_nhdsWithin] with t ht
  rw [singleValued, reflectedPolylog_left hu ht]

end Polylog
