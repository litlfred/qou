/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.PowNeOneOfLtOne

/-!
# The `q`-exponential, step 4 of 28: `tendsto_norm_bracket`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 tendsto_norm_bracket
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- For `1 < ‖q‖` the brackets tend to infinity. -/
theorem tendsto_norm_bracket {q : 𝕜} (hq : 1 < ‖q‖) :
    Tendsto (fun n => ‖bracket q (n + 1)‖) atTop atTop := by
  have h1 : Tendsto (fun n : ℕ => (‖q‖ ^ (n + 1) - 1) / ‖1 - q‖) atTop atTop := by
    refine Tendsto.atTop_div_const (norm_pos_iff.mpr fun h => ?_)
      (tendsto_atTop_add_const_right _ _
        ((tendsto_pow_atTop_atTop_of_one_lt hq).comp (tendsto_add_atTop_nat 1)))
    rw [← sub_eq_zero.mp h, norm_one] at hq
    exact lt_irrefl _ hq
  refine tendsto_atTop_mono (fun n => ?_) h1
  refine div_le_of_le_mul₀ (norm_nonneg _) (norm_nonneg _) ?_
  rw [mul_comm, ← norm_mul, one_sub_mul_bracket, ← norm_pow, ← norm_one (α := 𝕜), norm_sub_rev]
  exact norm_sub_norm_le _ _

end MathlibExt.QExponential
