import QOU.Transcendental.HyperbolicVolume.Lorentz.CausalLiftB

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `causal_eq_comb`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `causal_eq_comb`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-- **A future causal vector is a nonnegative combination of two ideal points**, `∞` and
`w/c`: `(a, w, c) = (Q/c)·(1, 0, 0) + c·(|w/c|², w/c, 1)`. -/
theorem causal_eq_comb {X : ℝ × ℂ × ℝ} (hX : Causal X) :
    ∃ l₁ l₂ : ℝ, 0 ≤ l₁ ∧ 0 ≤ l₂ ∧ ∃ b : Option ℂ,
      X = l₁ • liftB none + l₂ • liftB b := by
  obtain ⟨hq, ha, hc⟩ := hX
  rcases hc.lt_or_eq with hc | hc
  · refine ⟨Q X / X.2.2, X.2.2, div_nonneg hq hc.le, hc.le, some (X.2.1 / X.2.2), ?_⟩
    have hc0 : X.2.2 ≠ 0 := hc.ne'
    obtain ⟨a, w, c⟩ := X
    simp only at hc0 ⊢
    simp only [liftB, Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk, mul_one, mul_zero,
      zero_add, Prod.mk.injEq]
    refine ⟨?_, ?_, trivial⟩
    · rw [Q_eq_norm, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hc]
      field_simp; ring
    · rw [smul_zero, zero_add, Complex.real_smul, mul_div_cancel₀ _ (by exact_mod_cast hc0)]
  · have hw : X.2.1 = 0 := by
      rw [Q_eq_norm, ← hc, mul_zero, zero_sub, neg_nonneg] at hq
      exact norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1
        (le_antisymm hq (sq_nonneg _)))
    refine ⟨X.1, 0, ha, le_refl _, none, ?_⟩
    obtain ⟨a, w, c⟩ := X
    simp only at hw hc ⊢
    simp [liftB, hw, ← hc]

end QOU.HyperbolicVolume
