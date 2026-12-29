import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspGrowth.AutNormInv

/-!
# Growth of a function which vanishes at the cusps: `le_autNorm`

A step of `CuspGrowth`.

Archimedean step: T2 le_autNorm
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set UpperHalfPlane
open scoped Real

/-- `|cz + d| ≥ min(1, y)`. -/
theorem le_autNorm (σ : SL2Z) (z : ℍ) : min 1 z.im ≤ autNorm σ z := by
  by_cases hc : σ.c = 0
  · have h1 : 1 ≤ autNorm σ z := by
      have hd : σ.d ≠ 0 := fun hd => (autNorm_pos σ z).ne' (by simp [autNorm, hc, hd])
      rw [autNorm, hc, Int.cast_zero, zero_mul, zero_add, Complex.norm_intCast]
      exact_mod_cast Int.one_le_abs hd
    exact (min_le_left _ _).trans h1
  · have h1 : (1 : ℝ) ≤ |(σ.c : ℝ)| := by exact_mod_cast Int.one_le_abs hc
    have h2 : |((σ.c : ℂ) * z + σ.d).im| ≤ autNorm σ z := abs_im_le_norm _
    have h3 : ((σ.c : ℂ) * z + σ.d).im = σ.c * z.im := by simp
    rw [h3, abs_mul, abs_of_pos z.im_pos] at h2
    refine (min_le_right _ _).trans (le_trans ?_ h2)
    nlinarith [z.im_pos]

end QOU.MassTheory.McSpiritRolenModularResurgence
