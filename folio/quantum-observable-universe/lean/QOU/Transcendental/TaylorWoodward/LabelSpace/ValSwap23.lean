/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpace.ValSwap01

set_option autoImplicit false

/-!
# Labels, their positions, and the recurrence in every edge: `val_swap23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable (h : ℝ) (N : Lab)

theorem val_swap23 : labValue h (swap23 N) = labValue h N := by
  obtain ⟨x, f, a, b, c, d⟩ := N
  rw [labValue, labValue, S6, S6, ← sixJ_pull _ (Equiv.swap 2 3) (six_symm _ _ _ _ _ _)]
  congr 2; funext i j; fin_cases i <;> fin_cases j <;> rfl

end Lab

end

end QOU.TaylorWoodward
