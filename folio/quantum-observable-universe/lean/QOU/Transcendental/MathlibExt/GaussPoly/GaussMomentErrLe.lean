/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsWindowMomentSubLe

/-!
# The window moment error when both ends lie in `[L, U]`

If `L ≤ −α ≤ U` and `L ≤ β ≤ U` with `L > 0`, then `gaussMomentErr a α β i ≤ gaussMomentErrB a L U i`,
where the bound has the same recursion with every `e^{−a·end²}` replaced by `e^{−aL²}` and every
`|end|^{i+1}` by `U^{i+1}`:

  `B₀ = 2e^{−aL²}/(aL)`, `B₁ = e^{−aL²}/a`, `B_{i+2} = (i+1)/(2a)·B_i + U^{i+1}e^{−aL²}/a`.

So `B_i = e^{−aL²}·(polynomial in U, 1/a, 1/L)`: with a window `W ≍ √(N log N)` this is a negative
power of `N`.

Archimedean step: T3 gaussMomentErr_le_B
-/

namespace MathlibExt

open Real

/-- The uniform-ends bound for `gaussMomentErr`. -/
noncomputable def gaussMomentErrB (a L U : ℝ) : ℕ → ℝ
  | 0 => 2 * Real.exp (-a * L ^ 2) / (a * L)
  | 1 => Real.exp (-a * L ^ 2) / a
  | i + 2 => ((i : ℝ) + 1) / (2 * a) * gaussMomentErrB a L U i
      + U ^ (i + 1) * Real.exp (-a * L ^ 2) / a

theorem gaussMomentErr_le_B {a α β L U : ℝ} (ha : 0 < a) (hL : 0 < L)
    (hαL : L ≤ -α) (hαU : -α ≤ U) (hβL : L ≤ β) (hβU : β ≤ U) (i : ℕ) :
    gaussMomentErr a α β i ≤ gaussMomentErrB a L U i := by
  have eβ : Real.exp (-a * β ^ 2) ≤ Real.exp (-a * L ^ 2) := by
    have : L ^ 2 ≤ β ^ 2 := pow_le_pow_left₀ hL.le hβL 2
    apply Real.exp_le_exp.mpr; nlinarith
  have eα : Real.exp (-a * α ^ 2) ≤ Real.exp (-a * L ^ 2) := by
    have : L ^ 2 ≤ (-α) ^ 2 := pow_le_pow_left₀ hL.le hαL 2
    apply Real.exp_le_exp.mpr; nlinarith
  have hβ : 0 < β := hL.trans_le hβL
  have hα : 0 < -α := hL.trans_le hαL
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    match i, ih with
    | 0, _ =>
        simp only [gaussMomentErr, gaussMomentErrB]
        have h1 : Real.exp (-a * β ^ 2) / (a * β) ≤ Real.exp (-a * L ^ 2) / (a * L) := by
          apply div_le_div₀ (Real.exp_pos _).le eβ (by positivity)
          exact mul_le_mul_of_nonneg_left hβL ha.le
        have h2 : Real.exp (-a * α ^ 2) / (a * -α) ≤ Real.exp (-a * L ^ 2) / (a * L) := by
          apply div_le_div₀ (Real.exp_pos _).le eα (by positivity)
          exact mul_le_mul_of_nonneg_left hαL ha.le
        have : 2 * Real.exp (-a * L ^ 2) / (a * L)
            = Real.exp (-a * L ^ 2) / (a * L) + Real.exp (-a * L ^ 2) / (a * L) := by ring
        linarith
    | 1, _ =>
        simp only [gaussMomentErr, gaussMomentErrB]
        rw [div_le_div_iff₀ (by positivity) ha]
        nlinarith
    | i + 2, ih =>
        simp only [gaussMomentErr, gaussMomentErrB]
        have hi := ih i (by omega)
        have hc : 0 ≤ ((i : ℝ) + 1) / (2 * a) := by positivity
        have hpβ : |β| ^ (i + 1) ≤ U ^ (i + 1) := by
          rw [abs_of_pos hβ]; exact pow_le_pow_left₀ hβ.le hβU _
        have hpα : |α| ^ (i + 1) ≤ U ^ (i + 1) := by
          rw [abs_of_neg (by linarith)]; exact pow_le_pow_left₀ hα.le hαU _
        have hU : 0 ≤ U ^ (i + 1) := by
          have : 0 ≤ U := by linarith
          positivity
        have t : |β| ^ (i + 1) * Real.exp (-a * β ^ 2) + |α| ^ (i + 1) * Real.exp (-a * α ^ 2)
            ≤ 2 * (U ^ (i + 1) * Real.exp (-a * L ^ 2)) := by
          have := mul_le_mul hpβ eβ (Real.exp_pos _).le hU
          have := mul_le_mul hpα eα (Real.exp_pos _).le hU
          linarith
        have t' : (|β| ^ (i + 1) * Real.exp (-a * β ^ 2) + |α| ^ (i + 1) * Real.exp (-a * α ^ 2))
            / (2 * a) ≤ U ^ (i + 1) * Real.exp (-a * L ^ 2) / a := by
          rw [div_le_div_iff₀ (by positivity) ha]; nlinarith
        have := mul_le_mul_of_nonneg_left hi hc
        linarith

end MathlibExt
