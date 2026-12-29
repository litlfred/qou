import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.TendstoSymb

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `abs_resc_le`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

/-- The rescaled integrand. -/
noncomputable def resc (W : Walk ℝ ι) (s r : ℝ) (u : ι → ℝ) : ℝ :=
  (zone ι).indicator (fun θ => exp (-(s * r ^ 2 * W.symb θ))) (r⁻¹ • u)

theorem abs_resc_le (W : Walk ℝ ι) {s c : ℝ} (hs : 0 < s)
    (h : ∀ θ ∈ zone ι, c * sq θ ≤ W.symb θ) (r : ℝ) (hr : 0 < r) (u : ι → ℝ) :
    |W.resc s r u| ≤ exp (-(s * c * sq u)) := by
  rw [resc, Set.indicator]
  split_ifs with hz
  · rw [abs_of_pos (exp_pos _), exp_le_exp, neg_le_neg_iff]
    have := mul_le_mul_of_nonneg_left (h _ hz) (by positivity : 0 ≤ s * r ^ 2)
    rw [sq_smul] at this
    refine le_trans (le_of_eq ?_) this
    field_simp
  · simpa using (exp_pos _).le

end Walk

end LatticeWalk.Decay
