import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.RayNe

/-!
# Divisor sums of a Laplace integral: `norm_dk_le`

A step of `DivisorLaplace`.

Archimedean step: T2 norm_dk_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

theorem norm_dk_le {e : ℂ} (hn : ‖e‖ = 1) (he : e.im ≠ 0) (N : ℕ) {t : ℝ} (ht : 0 < t) :
    ‖dk N (t * e)‖ ≤ 2 / |e.im| * t ^ N := by
  have h0 : 0 < |e.im| := abs_pos.2 he
  have h1 : ∀ ε : ℂ, ε = 1 ∨ ε = -1 → ‖geomKer N (ε * (t * e))‖ ≤ 1 / |e.im| * t ^ N :=
    fun ε hε => by
      have h2 := ray_ne hn t ε hε
      have h3 : ‖ε‖ = 1 := by rcases hε with rfl | rfl <;> simp
      rw [geomKer, norm_mul, norm_pow, norm_mul, norm_mul, h3, hn, norm_real,
        Real.norm_of_nonneg ht.le, one_mul, mul_one, norm_inv, mul_comm, ← one_div]
      gcongr
  have h2 := h1 1 (.inl rfl)
  have h3 := h1 (-1) (.inr rfl)
  rw [one_mul] at h2; rw [neg_one_mul] at h3
  calc _ ≤ _ := norm_sub_le _ _
    _ ≤ _ := add_le_add h2 h3
    _ = _ := by ring

end QOU.MassTheory.McSpiritRolenModularResurgence
