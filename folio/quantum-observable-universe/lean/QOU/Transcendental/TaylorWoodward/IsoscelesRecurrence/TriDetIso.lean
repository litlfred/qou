/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.TetrahedronLabels
import QOU.Transcendental.TaylorWoodward.HyperbolicRecurrence
import QOU.Transcendental.TaylorWoodward.IsoscelesTransport
import MathlibExt.QuantumSixJ.TwoColour
import MathlibExt.QuantumSixJ.ZeroColour
import QOU.Transcendental.TaylorWoodward.SixJSingleTerm

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

/-- `n` has isosceles faces at the edge `01` -/
structure Iso (n : Fin 4 → Fin 4 → ℕ) (A B F : ℕ) : Prop where
  h02 : n 0 2 = A
  h12 : n 1 2 = A
  h03 : n 0 3 = B
  h13 : n 1 3 = B
  h23 : n 2 3 = F

/-- the edge lengths `f, A, B` -/
def isoP (h : ℝ) (A B F : ℕ) : ℝ × ℝ × ℝ := (len h F, len h A, len h B)

theorem triDet_iso (x a : ℝ) : triDet x a a = (Real.cosh x - 1) * (2 * Real.cosh a ^ 2 - 1 - Real.cosh x) := by
  unfold triDet; ring

end

end QOU.TaylorWoodward
