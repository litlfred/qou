/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence.FaceRootIso

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence: `angleNum_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

theorem angleNum_iso (h x f a b : ℝ) : angleNum h x f a a b b = (Real.cosh x - Real.cosh h) * iN h (x, f, a, b) := by
  unfold angleNum iN; ring

end

end QOU.TaylorWoodward
