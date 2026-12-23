/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Linear interpolation of a curve with Lipschitz derivative

On a step `[a, a + h]` containing `σ`, the chord of `γ` is within `2 L h²` of `γ(σ)` and its slope
`h⁻¹ (γ(a + h) - γ(a))` is within `3 L h` of `γ'(σ)` (`norm_interp_sub_le`), given the Taylor
bound with constant `2 L` and an `L`-Lipschitz derivative. The interpolation error is a convex
combination of two Taylor remainders, whose linear terms cancel.

Archimedean step: T3 MathlibExt.norm_interp_sub_le

No `sorry`, no axiom, no empirical input.
-/

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace MathlibExt

/-- **The chord of a curve with Lipschitz derivative is close to the curve, and its slope is close
to the tangent.** -/
theorem norm_interp_sub_le {γ γ' : ℝ → E} {L : ℝ} (hL : 0 ≤ L)
    (hT : ∀ a b, ‖γ b - γ a - (b - a) • γ' a‖ ≤ 2 * L * (b - a) ^ 2)
    (hLip : ∀ x y, ‖γ' x - γ' y‖ ≤ L * |x - y|) {a σ h : ℝ} (hh : 0 < h) (h1 : a ≤ σ)
    (h2 : σ ≤ a + h) :
    ‖γ a + ((σ - a) / h) • (γ (a + h) - γ a) - γ σ‖ ≤ 2 * L * h ^ 2 ∧
      ‖h⁻¹ • (γ (a + h) - γ a) - γ' σ‖ ≤ 3 * L * h := by
  set β := (σ - a) / h
  have hβ0 : 0 ≤ β := div_nonneg (by linarith) hh.le
  have hβ1 : β ≤ 1 := (div_le_one hh).mpr (by linarith)
  constructor
  · have e : γ a + β • (γ (a + h) - γ a) - γ σ =
        (1 - β) • (γ a - γ σ - (a - σ) • γ' σ) + β • (γ (a + h) - γ σ - (a + h - σ) • γ' σ) := by
      have hlin : (1 - β) * (a - σ) + β * (a + h - σ) = 0 := by
        simp only [β]; field_simp; ring
      have : ((1 - β) * (a - σ) + β * (a + h - σ)) • γ' σ = 0 := by rw [hlin, zero_smul]
      rw [add_smul, mul_smul, mul_smul] at this
      rw [← sub_eq_zero]
      rw [← this]
      simp only [smul_sub, sub_smul, one_smul]; abel
    rw [e]
    have t1 := hT σ a
    have t2 := hT σ (a + h)
    have s1 : (σ - a) ^ 2 ≤ h ^ 2 := sq_le_sq' (by linarith) (by linarith)
    have s2 : (a + h - σ) ^ 2 ≤ h ^ 2 := sq_le_sq' (by linarith) (by linarith)
    have s1' : (a - σ) ^ 2 = (σ - a) ^ 2 := by ring
    have hL2 : 0 ≤ 2 * L := by linarith
    calc _ ≤ ‖(1 - β) • (γ a - γ σ - (a - σ) • γ' σ)‖ +
          ‖β • (γ (a + h) - γ σ - (a + h - σ) • γ' σ)‖ := norm_add_le _ _
      _ ≤ (1 - β) * (2 * L * h ^ 2) + β * (2 * L * h ^ 2) := by
          rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg hβ0,
            abs_of_nonneg (by linarith)]
          exact add_le_add (mul_le_mul_of_nonneg_left
            (t1.trans (by rw [s1']; exact mul_le_mul_of_nonneg_left s1 hL2)) (by linarith))
            (mul_le_mul_of_nonneg_left (t2.trans (mul_le_mul_of_nonneg_left s2 hL2)) hβ0)
      _ = 2 * L * h ^ 2 := by ring
  · have e : h⁻¹ • (γ (a + h) - γ a) - γ' σ =
        h⁻¹ • (γ (a + h) - γ a - (a + h - a) • γ' a) + (γ' a - γ' σ) := by
      simp only [smul_sub, smul_smul, inv_mul_cancel₀ hh.ne', one_smul, show a + h - a = h by ring]
      abel
    rw [e]
    have t := hT a (a + h)
    rw [show a + h - a = h by ring] at t
    calc _ ≤ ‖h⁻¹ • (γ (a + h) - γ a - (a + h - a) • γ' a)‖ + ‖γ' a - γ' σ‖ := norm_add_le _ _
      _ ≤ h⁻¹ * (2 * L * h ^ 2) + L * h := by
          rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hh),
            show a + h - a = h by ring]
          gcongr
          exact (hLip a σ).trans (mul_le_mul_of_nonneg_left
            (by rw [abs_sub_comm, abs_of_nonneg (by linarith)]; linarith) hL)
      _ = 3 * L * h := by field_simp; ring

end MathlibExt
