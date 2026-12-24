/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import QOU.Transcendental.TaylorWoodward.TurningAiry

set_option autoImplicit false

/-!
# The Airy scale

At the turning point the gap `1 - a^2` is linear, and the angle is a square root, with uniform errors.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

/-- the recurrence at a turning point `t` near zero, with step `e` -/
structure Local (C c ρ T : ℝ) (e t : ℝ) (a a₁ a₂ a₃ Ψ : ℝ → ℝ) : Prop where
  turn : Turn C c ρ t a a₁ a₂ a₃
  e0 : 0 < e
  tT : |t| ≤ T * e
  phase : Phase e t ρ a Ψ
  start : Tendsto Ψ (𝓝[>] t) (𝓝 0)
  quad : ∀ s, 0 ≤ s → s ≤ ρ → |a s - 1 - a₁ t * (s - t)| ≤ C * (s - t) ^ 2

/-- twice the slope at the turning point -/
def slp (t : ℝ) (a₁ : ℝ → ℝ) : ℝ := -(2 * a₁ t)

/-- the unit of length at the turning point -/
def unit (e t : ℝ) (a₁ : ℝ → ℝ) : ℝ := (slp t a₁ * e) ^ (1 / 3 : ℝ)

/-- the point with the coordinate `x` -/
def pt (e t : ℝ) (a₁ : ℝ → ℝ) (x : ℝ) : ℝ := t + e / unit e t a₁ * x

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Local.slp_mem (H : Local C c ρ T e t a a₁ a₂ a₃ Ψ) (h : t ≤ ρ) : 2 * c ≤ slp t a₁ ∧ slp t a₁ ≤ 2 * C := by
  have m : t ∈ Icc t ρ := left_mem_Icc.2 h
  have := H.turn.slope t m
  have := (abs_le.1 (H.turn.coef.b1 t m)).1
  unfold slp; constructor <;> linarith

end

end QOU.TaylorWoodward.TurningPoint
