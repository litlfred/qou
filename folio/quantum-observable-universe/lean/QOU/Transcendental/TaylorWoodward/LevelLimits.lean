/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Defs
import QOU.Transcendental.TaylorWoodward.QuantumIntegerSinh
import MathlibExt.PositiveLevel
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

set_option autoImplicit false

/-!
# `r(k) → ∞`, `(k x + 1) π / r(k) → π x / (r - 2)` and `r(k) sinh (π / r(k)) → π`
-/

namespace QOU.TaylorWoodward

open Filter Topology

theorem level_limits {r : ℝ} (hr : 2 < r) :
    Tendsto (level r) atTop atTop ∧
    (∀ x : ℕ, Tendsto (fun k : ℕ => ((k * x + 1 : ℕ) : ℝ) * (Real.pi / level r k)) atTop
      (𝓝 (Real.pi * x / (r - 2)))) ∧
    Tendsto (fun k => level r k * Real.sinh (Real.pi / level r k)) atTop (𝓝 Real.pi) := by
  have pos : ∀ k, 0 < level r k := fun k => MathlibExt.level_pos hr k
  have h0 : Tendsto (level r) atTop atTop :=
    tendsto_atTop_add_const_right _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const (by linarith))
  refine ⟨h0, fun x => ?_, ?_⟩
  · have h1 : Tendsto (fun k : ℕ => (level r k)⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero.comp h0
    have hd : r - 2 ≠ 0 := by linarith
    have h2 : ∀ k : ℕ, ((k * x + 1 : ℕ) : ℝ) * (Real.pi / level r k) =
        Real.pi * x / (r - 2) + (Real.pi - 2 * Real.pi * x / (r - 2)) * (level r k)⁻¹ := fun k => by
      have h3 := (pos k).ne'
      have h4 : (k : ℝ) = (level r k - 2) / (r - 2) := by unfold level; field_simp; ring
      push_cast
      generalize level r k = L at *
      rw [h4]; field_simp; ring
    simp only [h2]
    simpa using tendsto_const_nhds.add (h1.const_mul (Real.pi - 2 * Real.pi * x / (r - 2)))
  · have h := (Real.hasDerivAt_sinh 0).tendsto_slope_zero
    have h1 : Tendsto (fun k => Real.pi / level r k) atTop (𝓝[≠] 0) :=
      tendsto_nhdsWithin_iff.2 ⟨h0.const_div_atTop _, .of_forall fun k => (div_pos Real.pi_pos (pos k)).ne'⟩
    have h2 := (h.comp h1).const_mul Real.pi
    simp only [Real.cosh_zero, mul_one] at h2
    refine h2.congr fun k => ?_
    have h3 := (pos k).ne'
    have h4 := Real.pi_pos.ne'
    simp only [Function.comp, zero_add, Real.sinh_zero, sub_zero, smul_eq_mul]
    field_simp

end QOU.TaylorWoodward
