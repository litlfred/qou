/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.TetrahedronSymmetry
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6: the quantities in the statement

Spins `j_ab` on the edges of a tetrahedron are written as `n a b = 2 j_ab`. The spins `k j_ab` are taken
at `q = exp (π / r(k))` with `r(k) = k (r - 2) + 2`.

-- Ref: [arxiv-math-0305113v3] Taylor, Woodward, Theorem 9.0.6
-/

namespace QOU.TaylorWoodward

open MathlibExt.QuantumSixJ

noncomputable section

/-- **The quantum `6j` symbol** `{j₀₁ j₁₂ j₀₂; j₂₃ j₀₃ j₁₃}` with the tetrahedral normalisation -/
def sixJ (q : ℝ) (n : Fin 4 → Fin 4 → ℕ) : ℝ :=
  √(tetraNum (q + q⁻¹) n / tetraDen (q + q⁻¹) n) * tetraSum (q + q⁻¹) n

/-- `r(k)` -/
def level (r : ℝ) (k : ℕ) : ℝ := k * (r - 2) + 2

/-- the loop value `q + q⁻¹` at `q = exp (π / R)` -/
def loop (R : ℝ) : ℝ := Real.exp (Real.pi / R) + (Real.exp (Real.pi / R))⁻¹

/-- the limiting edge lengths `2π j_ab / (r - 2)` -/
def edge (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) (a b : Fin 4) : ℝ := Real.pi * n a b / (r - 2)

/-- `s(k)` -/
def symbolAt (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) (k : ℕ) : ℝ :=
  sixJ (Real.exp (Real.pi / level r k)) fun a b => k * n a b

end

end QOU.TaylorWoodward
