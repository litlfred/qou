import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.IntegrablePhi

/-!
# The Laplace integral of the cotangent: `norm_cotLap_le`

A step of `CotLaplace`.

Archimedean step: T2 norm_cotLap_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include hn he in
theorem norm_cotLap_le : ∃ C : ℝ, 0 ≤ C ∧ ∀ A : ℂ, 0 < (A * e).re →
    ‖cotLap e A‖ ≤ C / (A * e).re ^ 2 := by
  refine ⟨2 / (2 * Real.pi * |e.im|) ^ 2 * (∑' j : ℕ, 1 / ((j : ℝ) + 1) ^ 2),
    mul_nonneg (by positivity) (tsum_nonneg fun j => by positivity), fun A hA => ?_⟩
  refine (norm_integral_le_of_norm_le ((integrable_pow_mul_exp hA 1).const_mul _)
    ((ae_restrict_mem measurableSet_Ioi).mono fun s hs =>
      norm_exp_mul_le hn (norm_phi_le hn he hs))).trans (le_of_eq ?_)
  rw [integral_const_mul, integral_pow_mul_exp_real hA 1]
  simp; ring

end

end MathlibExt.EisensteinHalf
