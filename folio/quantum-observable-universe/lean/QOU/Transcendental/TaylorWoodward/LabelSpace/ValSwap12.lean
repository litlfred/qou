/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.TetrahedronLabels
import QOU.Transcendental.TaylorWoodward.VertexRelations
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace
import QOU.Transcendental.TaylorWoodward.Transport
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics

set_option autoImplicit false

/-!
# Labels, their positions, and the recurrence in every edge
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

/-- the shifted edge lengths `(n + 1) h` -/
def pos (h : ℝ) (N : Lab) : EdgeSpace :=
  (len h N.1, len h N.2.1, len h N.2.2.1, len h N.2.2.2.1, len h N.2.2.2.2.1, len h N.2.2.2.2.2)

/-- the normalised symbol -/
def labValue (h : ℝ) (N : Lab) : ℝ := scale h * S6 h N.1 N.2.1 N.2.2.1 N.2.2.2.1 N.2.2.2.2.1 N.2.2.2.2.2

variable (h : ℝ) (N : Lab)

theorem val_swap12 : labValue h (swap12 N) = labValue h N := by
  obtain ⟨x, f, a, b, c, d⟩ := N
  rw [labValue, labValue, S6, S6, ← sixJ_pull _ (Equiv.swap 1 2) (six_symm _ _ _ _ _ _)]
  congr 2; funext i j; fin_cases i <;> fin_cases j <;> rfl

end Lab

end

end QOU.TaylorWoodward
