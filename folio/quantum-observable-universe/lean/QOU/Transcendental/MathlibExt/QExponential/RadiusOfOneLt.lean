/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.TendstoNormBracket

/-!
# The `q`-exponential, step 5 of 29: `radius_of_one_lt`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_of_one_lt
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- **The series is entire for `1 < ‖q‖`.** -/
theorem radius_of_one_lt {q : 𝕜} (hq : 1 < ‖q‖) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius = ⊤ := by
  have h := factorial_ne_zero (pow_ne_one_of_one_lt hq)
  refine FormalMultilinearSeries.ofScalars_radius_eq_top_of_tendsto 𝕜 _
    (Eventually.of_forall fun n => inv_ne_zero (h n)) ?_
  simp only [Nat.succ_eq_add_one, coeff_ratio h]
  exact (tendsto_norm_bracket hq).inv_tendsto_atTop

end MathlibExt.QExponential
