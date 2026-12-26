/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence.TriDetIso

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence: `faceRoot_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

theorem faceRoot_iso (x f a b : ℝ) : faceRoot x a a b b = (Real.cosh x - 1) * iG (x, f, a, b) := by
  rw [faceRoot, triDet_iso, triDet_iso, iG, iD, ← Real.sqrt_sq (sub_nonneg.2 (Real.one_le_cosh x)),
    ← Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (sub_nonneg.2 (Real.one_le_cosh x))]
  congr 1; ring

end

end QOU.TaylorWoodward
