import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.RayDiv

/-!
# The median sum of the Type-6 series: `ray_ne_pole`

A step of `Type6Median`.

Archimedean step: T2 ray_ne_pole
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem ray_ne_pole {θ : ℝ} (hθ : Real.cos θ ≠ 0) (t : ℝ) (m : ℕ) (hm : 0 < m) :
    (t : ℂ) * exp (θ * I) ≠ aa * m ∧ (t : ℂ) * exp (θ * I) ≠ -(aa * m) := by
  have h0 : aa * (m : ℂ) ≠ 0 := mul_ne_zero aa_ne (by exact_mod_cast hm.ne')
  have h1 := ray_div θ t hm
  have h2 : (ee θ).im ≠ 0 := by rw [ee_im]; exact neg_ne_zero.2 hθ
  have key : ∀ ε : ℝ, ε ≠ 0 → (t : ℂ) * exp (θ * I) ≠ ε * (aa * m) := fun ε hε h => by
    rw [h, mul_div_cancel_right₀ _ h0] at h1
    have h3 := congrArg im h1
    rw [ofReal_im, im_ofReal_mul] at h3
    rcases mul_eq_zero.1 h3.symm with h4 | h4
    · rw [h4, ofReal_zero, zero_mul] at h1; exact hε (by exact_mod_cast h1)
    · exact h2 h4
  constructor
  · simpa using key 1 one_ne_zero
  · simpa using key (-1) (by norm_num)

end QOU.MassTheory.McSpiritRolenModularResurgence
