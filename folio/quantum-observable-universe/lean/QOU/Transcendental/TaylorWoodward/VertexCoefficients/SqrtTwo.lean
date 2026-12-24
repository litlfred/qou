/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeMove
import QOU.Transcendental.TaylorWoodward.VertexTriangle

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

/-- the coefficients of the relation `star_up` -/
def up₀ (h : ℝ) (y : EdgeSpace) : ℝ := √(Real.sinh ((y.2.2.2.1 + y.2.2.2.2.2 + y.2.1 + h) / 2) *
  Real.sinh ((y.2.2.2.1 + y.2.2.2.2.2 - y.2.1 + h) / 2)) * Real.sinh y.1

def up₁ (h : ℝ) (y : EdgeSpace) : ℝ := √(Real.sinh ((y.2.2.1 + y.2.2.2.1 - y.1 + h) / 2) *
  Real.sinh ((y.2.2.2.2.1 + y.2.2.2.2.2 - y.1 + h) / 2) * Real.sinh ((y.1 + y.2.2.1 - y.2.2.2.1 - h) / 2) *
  Real.sinh ((y.1 + y.2.2.2.2.1 - y.2.2.2.2.2 - h) / 2))

def up₂ (h : ℝ) (y : EdgeSpace) : ℝ := √(Real.sinh ((y.1 + y.2.2.2.1 - y.2.2.1 + h) / 2) *
  Real.sinh ((y.1 + y.2.2.2.1 + y.2.2.1 + h) / 2) * Real.sinh ((y.1 + y.2.2.2.2.2 - y.2.2.2.2.1 + h) / 2) *
  Real.sinh ((y.1 + y.2.2.2.2.2 + y.2.2.2.2.1 + h) / 2))

/-- the coefficients of the relation `star_down` -/
def down₀ (h : ℝ) (y : EdgeSpace) : ℝ := √(Real.sinh ((y.2.2.2.2.2 + y.2.1 - y.2.2.2.1 - h) / 2) *
  Real.sinh ((y.2.2.2.1 + y.2.1 - y.2.2.2.2.2 + h) / 2)) * Real.sinh y.1

def down₁ (h : ℝ) (y : EdgeSpace) : ℝ := √(Real.sinh ((y.2.2.1 + y.2.2.2.1 - y.1 + h) / 2) *
  Real.sinh ((y.1 + y.2.2.2.2.2 + y.2.2.2.2.1 - h) / 2) * Real.sinh ((y.1 + y.2.2.1 - y.2.2.2.1 - h) / 2) *
  Real.sinh ((y.1 + y.2.2.2.2.2 - y.2.2.2.2.1 - h) / 2))

def down₂ (h : ℝ) (y : EdgeSpace) : ℝ := √(Real.sinh ((y.1 + y.2.2.2.1 - y.2.2.1 + h) / 2) *
  Real.sinh ((y.1 + y.2.2.2.1 + y.2.2.1 + h) / 2) * Real.sinh ((y.1 + y.2.2.2.2.1 - y.2.2.2.2.2 + h) / 2) *
  Real.sinh ((y.2.2.2.2.1 + y.2.2.2.2.2 - y.1 - h) / 2))

theorem sqrt_two {c₁ c₂ s : ℝ} (hs : 0 ≤ s) : √(c₁ * c₂) * s = √((c₁ * s) * (c₂ * s)) := by
  rw [show (c₁ * s) * (c₂ * s) = c₁ * c₂ * s ^ 2 by ring, Real.sqrt_mul' _ (sq_nonneg s), Real.sqrt_sq hs]

end

end QOU.TaylorWoodward
