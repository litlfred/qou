/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence.IsoRec

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence: `isoU_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

variable {h : ℝ} {n : Fin 4 → Fin 4 → ℕ} {A B F : ℕ}

theorem isoU_eq (hn : Iso n A B F) (j : ℕ) : isoU h n j = sixJ (Real.exp h) (isoLab (2 * j) A B F) := by
  simp only [isoU, sixJ, tetraNum, tetraDen, tetraSum, setE_01, setE_02, setE_03, setE_12, setE_13, setE_23, hn.h02,
    hn.h12, hn.h03, hn.h13, hn.h23]
  rfl

end

end QOU.TaylorWoodward
