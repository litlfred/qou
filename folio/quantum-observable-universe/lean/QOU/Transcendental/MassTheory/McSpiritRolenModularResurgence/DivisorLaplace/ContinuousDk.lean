import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.NormDkLe

/-!
# Divisor sums of a Laplace integral: `continuous_dk`

A step of `DivisorLaplace`.

Archimedean step: T2 continuous_dk
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

theorem continuous_dk {e : ℂ} (hn : ‖e‖ = 1) (he : e.im ≠ 0) (N : ℕ) :
    Continuous fun t : ℝ => dk N (t * e) := by
  have h0 : 0 < |e.im| := abs_pos.2 he
  have h1 : ∀ t : ℝ, 1 - (t : ℂ) * e ≠ 0 := fun t => by
    have := ray_ne hn t 1 (.inl rfl)
    rw [one_mul] at this; exact norm_pos_iff.1 (h0.trans_le this)
  have h2 : ∀ t : ℝ, 1 - -((t : ℂ) * e) ≠ 0 := fun t => by
    have := ray_ne hn t (-1) (.inr rfl)
    rw [neg_one_mul] at this; exact norm_pos_iff.1 (h0.trans_le this)
  unfold dk geomKer
  exact ((by fun_prop : Continuous fun t : ℝ => ((t : ℂ) * e) ^ N).mul
    ((by fun_prop : Continuous fun t : ℝ => 1 - (t : ℂ) * e).inv₀ h1)).sub
    ((by fun_prop : Continuous fun t : ℝ => (-((t : ℂ) * e)) ^ N).mul
    ((by fun_prop : Continuous fun t : ℝ => 1 - -((t : ℂ) * e)).inv₀ h2))

end QOU.MassTheory.McSpiritRolenModularResurgence
