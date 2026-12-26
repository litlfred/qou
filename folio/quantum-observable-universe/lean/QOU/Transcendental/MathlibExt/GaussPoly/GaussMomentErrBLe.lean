/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.GaussMomentErrLe

/-!
# A closed form for the uniform-ends moment error

If `1 ≤ L`, `0 ≤ U ≤ M` and `1/a ≤ M`, `1 ≤ M`, then

  `gaussMomentErrB a L U i ≤ 2·(i+1)!·M^{i+1}·e^{−aL²}`,

by induction along the recursion (`(i+1)·(i+1)! + 1 ≤ 2·(i+3)!`). With a window `W ≍ √(N log N)`
and `M ≍ N`, this is `e^{−aL²}` times a fixed power of `N`.

Archimedean step: T3 gaussMomentErrB_le
-/

namespace MathlibExt

open Real

theorem gaussMomentErrB_le {a L U M : ℝ} (ha : 0 < a) (hL : 1 ≤ L) (hM : 1 ≤ M) (hU0 : 0 ≤ U)
    (hU : U ≤ M) (haM : 1 / a ≤ M) (i : ℕ) :
    gaussMomentErrB a L U i ≤ 2 * ((i + 1).factorial : ℝ) * M ^ (i + 1) * Real.exp (-a * L ^ 2) := by
  set E := Real.exp (-a * L ^ 2) with hE
  have hE0 : 0 < E := Real.exp_pos _
  have hM0 : 0 < M := by linarith
  have haM' : 1 ≤ a * M := by rw [div_le_iff₀ ha] at haM; linarith
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    match i, ih with
    | 0, _ =>
        simp only [gaussMomentErrB, zero_add, Nat.factorial_one, Nat.cast_one, mul_one, pow_one]
        have hL0 : 0 < L := by linarith
        have h : 1 ≤ a * L * M := by
          have := mul_le_mul_of_nonneg_left hL (by positivity : (0:ℝ) ≤ a * M)
          nlinarith
        rw [div_le_iff₀ (by positivity)]
        have := mul_le_mul_of_nonneg_left h (by positivity : (0:ℝ) ≤ 2 * E)
        nlinarith
    | 1, _ =>
        simp only [gaussMomentErrB]
        have hM2 : M ≤ 4 * M ^ 2 := by nlinarith
        calc E / a = E * (1 / a) := by ring
          _ ≤ E * M := by gcongr
          _ ≤ E * (4 * M ^ 2) := by gcongr
          _ = _ := by norm_num [Nat.factorial]; ring
    | i + 2, ih =>
        simp only [gaussMomentErrB]
        have hi := ih i (by omega)
        have hUi : U ^ (i + 1) ≤ M ^ (i + 1) := pow_le_pow_left₀ hU0 hU _
        have t2 : U ^ (i + 1) * E / a ≤ M ^ (i + 2) * E := by
          rw [div_le_iff₀ ha, pow_succ]
          have h1 : U ^ (i + 1) * E ≤ M ^ (i + 1) * E := by gcongr
          have h0 : 0 ≤ M ^ (i + 1) * E := by positivity
          have h2 := mul_le_mul_of_nonneg_left haM' h0
          calc U ^ (i + 1) * E ≤ M ^ (i + 1) * E * 1 := by rw [mul_one]; exact h1
            _ ≤ M ^ (i + 1) * E * (a * M) := h2
            _ = _ := by ring
        have t1 : ((i : ℝ) + 1) / (2 * a) * gaussMomentErrB a L U i
            ≤ ((i : ℝ) + 1) * ((i + 1).factorial : ℝ) * M ^ (i + 2) * E := by
          have hB0 : 0 ≤ gaussMomentErrB a L U i ∨ gaussMomentErrB a L U i < 0 := le_or_gt _ _
          have hc : ((i : ℝ) + 1) / (2 * a) ≤ ((i : ℝ) + 1) / 2 * M := by
            rw [div_le_iff₀ (by positivity)]; nlinarith
          have hc0 : 0 ≤ ((i : ℝ) + 1) / (2 * a) := by positivity
          rcases hB0 with h | h
          · calc ((i : ℝ) + 1) / (2 * a) * gaussMomentErrB a L U i
                ≤ ((i : ℝ) + 1) / 2 * M * (2 * ((i + 1).factorial : ℝ) * M ^ (i + 1) * E) := by
                  gcongr
              _ = _ := by rw [pow_succ]; ring
          · have : ((i : ℝ) + 1) / (2 * a) * gaussMomentErrB a L U i ≤ 0 :=
              mul_nonpos_of_nonneg_of_nonpos hc0 h.le
            have : 0 ≤ ((i : ℝ) + 1) * ((i + 1).factorial : ℝ) * M ^ (i + 2) * E := by positivity
            linarith
        have hfac : ((i + 2 + 1).factorial : ℝ) = (i + 3) * (i + 2) * (i + 1).factorial := by
          rw [Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
        rw [hfac]
        have hM1 : M ^ (i + 2) ≤ M ^ (i + 2 + 1) := pow_le_pow_right₀ hM (by omega)
        have hf1 : (1 : ℝ) ≤ ((i + 1).factorial : ℝ) := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.factorial_ne_zero _)
        have hi0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
        have key : ((i : ℝ) + 1) * ((i + 1).factorial : ℝ) + 1
            ≤ 2 * ((i : ℝ) + 3) * ((i : ℝ) + 2) * ((i + 1).factorial : ℝ) := by nlinarith
        have hP : 0 ≤ M ^ (i + 2) * E := by positivity
        calc ((i : ℝ) + 1) / (2 * a) * gaussMomentErrB a L U i + U ^ (i + 1) * E / a
            ≤ (((i : ℝ) + 1) * ((i + 1).factorial : ℝ) + 1) * (M ^ (i + 2) * E) := by nlinarith
          _ ≤ (2 * ((i : ℝ) + 3) * ((i : ℝ) + 2) * ((i + 1).factorial : ℝ)) * (M ^ (i + 2) * E) := by
              gcongr
          _ ≤ (2 * ((i : ℝ) + 3) * ((i : ℝ) + 2) * ((i + 1).factorial : ℝ)) * (M ^ (i + 2 + 1) * E) := by
              gcongr
          _ = _ := by ring

end MathlibExt
