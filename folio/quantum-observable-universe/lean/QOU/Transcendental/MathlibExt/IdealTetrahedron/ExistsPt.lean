import QOU.Transcendental.MathlibExt.IdealTetrahedron.AreaPerpVec

/-!
# The volume integral of an ideal tetrahedron, step 2 of 14: `exists_pt`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.exists_pt`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The points that approach the corner `v`. -/
theorem exists_pt {v : Fin 2 → ℂ} (h : v ≠ 0) (n : ℕ) : ∃ x : cone Plane, hermCoords x = rankOne v + cornerScale n ^ 2 • rankOne (perpVec v) := by
  have h' : area v ((cornerScale n : ℂ) • perpVec v) ≠ 0 := by
    have : area v ((cornerScale n : ℂ) • perpVec v) = cornerScale n * area v (perpVec v) := by
      simp only [area, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]
    exact mul_ne_zero (Complex.ofReal_ne_zero.2 (Nat.one_div_pos_of_nat (α := ℝ) (n := n)).ne') (area_perpVec h)
  refine ⟨sqPt (mkU v _ h'), ?_⟩
  rw [hermCoords_sqPt, colVec_mkU, show colVec (mkU v _ h' : Plane) 1 = _ from funext fun i => matEntry_mkP _ i 1]
  change _ + rankOne ((cornerScale n : ℂ) • perpVec v) = _
  rw [rankOne_smul, Complex.normSq_ofReal, ← pow_two]

end MathlibExt.GeneralLinear
