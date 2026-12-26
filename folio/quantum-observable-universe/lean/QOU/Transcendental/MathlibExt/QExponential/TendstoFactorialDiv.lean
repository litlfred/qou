/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.FactorialAsymptotic

/-!
# The `q`-exponential, step 26 of 28: `tendsto_factorial_div`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 tendsto_factorial_div
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- `[n]_q! / q^{n(n-1)/2} → 1` as `q → ∞`. -/
theorem tendsto_factorial_div (n : ℕ) :
    Tendsto (fun q : ℝ => factorial q n / q ^ (n * (n - 1) / 2)) atTop (𝓝 1) := by
  have hc : Continuous fun p : ℝ => factorial p n := by
    unfold factorial bracket
    fun_prop
  have h0 : factorial (0 : ℝ) n = 1 :=
    prod_eq_one fun k _ => by rw [bracket, sum_range_succ']; simp
  have h1 := (hc.tendsto 0).comp tendsto_inv_atTop_zero
  rw [h0] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with q hq
  rw [Function.comp_apply, factorial_inversion (mul_inv_cancel₀ hq.ne'), mul_div_assoc,
    mul_div_cancel₀ _ (pow_pos hq _).ne']

end MathlibExt.QExponential
