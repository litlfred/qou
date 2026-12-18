import QOU.Transcendental.MassTheory.LatticeLocalCLT.ReturnKernel
import QOU.Transcendental.MassTheory.LatticeLocalCLT.JordanCosBound
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `LatticeLocalCLT`, step 3 of 11: the Gaussian dominator

The overview is in `LatticeLocalCLT.lean`.

On the window `|u| ≤ π√t`, the Jordan bound with `x = u/√t` gives
`2t(1 − cos(u/√t)) ≥ (4/π²) u²`, so `|scaled t u| ≤ exp(−(4/π²)u²)` for every `t > 0`; off
the window `scaled t u = 0`. The dominator does not depend on `t`.

Archimedean step: T3 scaled_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real Set

/-- **Gaussian dominator.** `‖scaled t u‖ ≤ exp(−(4/π²)u²)` for `t > 0`. -/
theorem scaled_le (t u : ℝ) (ht : 0 < t) :
    ‖scaled t u‖ ≤ exp (-(4 / π ^ 2) * u ^ 2) := by
  have hs : 0 < √t := sqrt_pos.mpr ht
  have hpi := pi_pos
  unfold scaled
  by_cases hu : u ∈ Ioc (-π * √t) (π * √t)
  · rw [indicator_of_mem hu, norm_of_nonneg (exp_nonneg _), exp_le_exp]
    have hx : |u / √t| ≤ π := by
      rw [abs_div, abs_of_pos hs, div_le_iff₀ hs, abs_le]
      exact ⟨by linarith [hu.1], hu.2⟩
    have hj := one_sub_cos_ge _ hx
    have hu2 : u ^ 2 = t * (u / √t) ^ 2 := by
      rw [div_pow, sq_sqrt ht.le]; field_simp
    rw [hu2]
    have : 0 ≤ t * (π ^ 2 * (1 - cos (u / √t)) - 2 * (u / √t) ^ 2) :=
      mul_nonneg ht.le (by linarith)
    have hp2 : 0 < π ^ 2 := by positivity
    rw [neg_mul, neg_le_neg_iff, div_mul_eq_mul_div, div_le_iff₀ hp2]
    nlinarith
  · rw [indicator_of_notMem hu, norm_zero]; exact (exp_pos _).le

end LatticeLocalCLT
end QOU.Archimedean
