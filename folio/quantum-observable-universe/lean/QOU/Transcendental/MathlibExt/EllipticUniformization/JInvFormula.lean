import QOU.Transcendental.MathlibExt.EllipticUniformization.JacobiQuartic
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsJInvEq
import QOU.Transcendental.MathlibExt.EllipticUniformization.DiscNeZero

/-!
# The modular invariant in terms of `g₂` and `g₃`

With `g₂ = 60 G₄` and `g₃ = 140 G₆`: `j (g₂³ - 27 g₃²) = 1728 g₂³`.

`G₄` is a multiple of `E`, and `G₆²` is a combination `b E³ + c D`, so `g₂³ - 27 g₃² = α E³ + β D`.
If `α` were not zero, the ratio `E³ / D` would take the value `-β / α`, because `j` takes every
value, and there the discriminant of a lattice would be zero. So `α = 0`. At `τ = i` the sum `G₆` is
zero and `E³ = 54 D` by Jacobi's identity, so `c = -54 b`.

Archimedean step: T2 `jInv_mul_disc`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem jInv_mul_disc {τ : ℂ} (h : 0 < τ.im) :
    jInv τ * ((60 * eis (per τ) 4) ^ 3 - 27 * (140 * eis (per τ) 6) ^ 2) =
      1728 * (60 * eis (per τ) 4) ^ 3 := by
  obtain ⟨a, ha⟩ := eis_four
  obtain ⟨b, c, hbc⟩ := eis_six_sq
  have hI : 0 < (I : ℂ).im := by simp
  have hEI : thE I ^ 3 = 54 * thD I := by
    have h2 : th2 I = th4 I := by
      have := th2_inv I_ne_zero
      rwa [show -1 / I = I by rw [div_eq_iff I_ne_zero, I_mul_I], neg_mul, I_mul_I, neg_neg,
          one_cpow,
        div_one, one_mul] at this
    have h3 := jacobi_quartic hI
    rw [h2] at h3
    simp only [thE, thD]
    rw [h2, mul_pow, mul_pow, show th3 I ^ 8 = (2 * th4 I ^ 4) ^ 2 by
        rw [← two_mul] at h3; rw [h3]; ring]
    ring
  have h6I : eis (per I) 6 = 0 := by
    have := (isForm_eis (k := 6) (by norm_num)).inv I hI
    simp only at this
    rw [show -1 / I = I by rw [div_eq_iff I_ne_zero, I_mul_I], show I ^ 6 = -1 by
      rw [show 6 = 4 + 2 by rfl, pow_add, I_pow_four, I_sq, one_mul]] at this
    linear_combination this / 2
  have hc : c = -54 * b := by
    have h1 := hbc I hI
    rw [h6I, hEI] at h1
    refine mul_right_cancel₀ (thD_ne hI) ?_
    linear_combination -h1
  set α : ℂ := 60 ^ 3 * a ^ 3 - 27 * 140 ^ 2 * b with hα
  have hdisc : ∀ τ : ℂ, 0 < τ.im → (60 * eis (per τ) 4) ^ 3 - 27 * (140 * eis (per τ) 6) ^ 2 =
      α * thE τ ^ 3 + 27 * 140 ^ 2 * 54 * b * thD τ := fun τ h => by
    rw [mul_pow 140, ha τ h, hbc τ h, hc, hα]; ring
  have hα0 : α = 0 := by
    by_contra h0
    obtain ⟨σ, hσ, hj⟩ := exists_jInv_eq (32 * (-(27 * 140 ^ 2 * 54 * b) / α))
    refine (isLattice_per hσ).disc_ne_zero ?_
    have h1 : 32 * thE σ ^ 3 / thD σ = 32 * (-(27 * 140 ^ 2 * 54 * b) / α) := hj
    rw [div_eq_iff (thD_ne hσ)] at h1
    have h2 : α * thE σ ^ 3 = -(27 * 140 ^ 2 * 54 * b) * thD σ := by
      field_simp at h1
      linear_combination h1
    rw [hdisc σ hσ, h2]; ring
  have hj : jInv τ * thD τ = 32 * thE τ ^ 3 := div_mul_cancel₀ _ (thD_ne h)
  rw [hdisc τ h, hα0, ha τ h]
  linear_combination 27 * 140 ^ 2 * 54 * b * hj + 1728 * thE τ ^ 3 * (hα0.symm.trans hα)

end

end MathlibExt.ModularInvariantOrbits
