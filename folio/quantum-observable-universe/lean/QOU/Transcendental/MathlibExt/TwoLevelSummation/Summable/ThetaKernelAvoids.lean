import QOU.Transcendental.MathlibExt.TwoLevelSummation.Summable.ExistsLower

/-!
# The square of the `q`-Euler series is summable at two levels: `thetaKernel_avoids`

A step of `Summable`.

Archimedean step: T2 thetaKernel_avoids
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory LaplaceKernel
open MathlibExt.QBorel (theta)
open QOU.Core.QPochhammerThetaTerm (tri)

theorem thetaKernel_avoids {ℓ : ℂ} (hℓ : 0 < ℓ.re) (a : ℂ)
    (h1 : ∀ n : ℤ, Complex.exp a ≠ Complex.exp ℓ ^ n)
    (h2 : ∀ n : ℤ, Complex.exp a ^ 2 ≠ Complex.exp ℓ ^ (2 * n + 1)) :
        (thetaKernel hℓ a).Avoids := by
  have hP : 1 < ‖Complex.exp ℓ‖ := by rw [Complex.norm_exp]; exact Real.one_lt_exp_iff.2 hℓ
  have h0 := Complex.exp_ne_zero ℓ
  have ha := Complex.exp_ne_zero a
  have hω : ∀ k : ℤ, Complex.exp ((thetaKernel hℓ a).ω k) = Complex.exp a * Complex.exp ℓ ^ k :=
      fun k => by
    change Complex.exp (a + k * ℓ) = _
    rw [Complex.exp_add, Complex.exp_int_mul]
  obtain ⟨δ, hδ, h3⟩ := exists_lower hP ha fun k hk => h1 (-k) (by
    rw [zpow_neg]; exact eq_inv_of_mul_eq_one_left hk)
  obtain ⟨ε, hε, h4⟩ :=
      exists_lower (P := Complex.exp ℓ ^ 2) (c := Complex.exp a ^ 2 / Complex.exp ℓ)
    (by rw [norm_pow]; exact one_lt_pow₀ hP two_ne_zero) (div_ne_zero (pow_ne_zero 2 ha) h0)
    fun k hk => h2 (-k) (by
      rw [div_mul_eq_mul_div, div_eq_one_iff_eq h0] at hk
      rw [zpow_add_one₀ h0, zpow_mul, zpow_neg, eq_comm,
          inv_mul_eq_iff_eq_mul₀ (zpow_ne_zero _ (zpow_ne_zero _ h0)),
        mul_comm]
      exact_mod_cast hk.symm)
  refine Avoids.of_lower (δ := min δ ε) (by positivity) (fun k => (min_le_left _ _).trans ?_)
    fun k => (min_le_right _ _).trans ?_
  · rw [hω]; exact h3 k
  · rw [hω]
    change ε ≤ ‖1 - _ / Complex.exp ℓ‖
    refine (h4 k).trans (le_of_eq ?_)
    congr 2
    rw [mul_pow, ← zpow_natCast (Complex.exp ℓ ^ k), ← zpow_mul, ← zpow_natCast (Complex.exp ℓ) 2,
        ← zpow_mul,
      mul_comm k]
    ring

end MathlibExt.TwoLevel
