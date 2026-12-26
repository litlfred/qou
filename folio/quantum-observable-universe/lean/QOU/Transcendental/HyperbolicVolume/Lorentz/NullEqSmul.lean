import QOU.Transcendental.HyperbolicVolume.Lorentz.CausalEqComb

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `null_eq_smul`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `null_eq_smul`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-- A future null vector is a nonnegative multiple of one ideal point. -/
theorem null_eq_smul {X : ℝ × ℂ × ℝ} (hX : Causal X) (h0 : Q X = 0) :
    ∃ κ : ℝ, 0 ≤ κ ∧ ∃ b : Option ℂ, X = κ • liftB b := by
  obtain ⟨-, ha, hc⟩ := hX
  rcases hc.lt_or_eq with hc | hc
  · refine ⟨X.2.2, hc.le, some (X.2.1 / X.2.2), ?_⟩
    have hc0 : X.2.2 ≠ 0 := hc.ne'
    obtain ⟨a, w, c⟩ := X
    simp only at hc0 h0 ⊢
    simp only [liftB, Prod.smul_mk, smul_eq_mul, mul_one, Prod.mk.injEq]
    refine ⟨?_, ?_, trivial⟩
    · rw [Q_eq_norm] at h0
      rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hc]
      field_simp; simp only at h0; linarith
    · rw [Complex.real_smul, mul_div_cancel₀ _ (by exact_mod_cast hc0)]
  · have hw : X.2.1 = 0 := by
      rw [Q_eq_norm, ← hc, mul_zero, zero_sub, neg_eq_zero] at h0
      exact norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h0)
    refine ⟨X.1, ha, none, ?_⟩
    obtain ⟨a, w, c⟩ := X
    simp only at hw hc ⊢
    simp [liftB, hw, ← hc]

end QOU.HyperbolicVolume
