import QOU.Transcendental.MathlibExt.StraightBlochWigner.AreaBase

/-!
# The straight class on two by two matrices, step 6 of 9: `hermCoords_actPt_basePt`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.hermCoords_actPt_basePt`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

attribute [local instance] PlaneConfiguration.leftMul

/-- The base points that go to a corner. -/
noncomputable def basePt (n : ℕ) : cone Plane := sqPt (mkU _ _ (area_base n))

/-- The coordinates of the moved base point. -/
theorem hermCoords_actPt_basePt (g : Planeˣ) (n : ℕ) :
    hermCoords (actPt g (basePt n)) = rankOne (colVec (g : Plane) 0) + cornerScale n ^ 2 • rankOne (colVec (g : Plane) 1) := by
  have c₁ : colVec (mkU _ _ (area_base n) : Plane) 1 = ![0, (cornerScale n : ℂ)] := funext fun i => matEntry_mkP _ i 1
  have e : Complex.normSq (cornerScale n : ℂ) = cornerScale n ^ 2 := by rw [Complex.normSq_ofReal, ← pow_two]
  rw [basePt, sqPt, ← actPt_mul]
  change hermCoords (sqPt _) = _
  rw [hermCoords_sqPt, Units.val_mul, colVec_mul, colVec_mul, colVec_mkU, c₁, ← e, ← rankOne_smul]
  congr 2 <;> funext i <;> simp [mulColumn, colVec, mul_comm]

end MathlibExt.GeneralLinear
