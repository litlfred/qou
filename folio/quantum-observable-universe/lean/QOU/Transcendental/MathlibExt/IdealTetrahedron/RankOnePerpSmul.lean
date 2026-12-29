import QOU.Transcendental.MathlibExt.IdealTetrahedron.IdealIntegralCycleSwap

/-!
# The volume integral of an ideal tetrahedron, step 10 of 14: `rankOne_perp_smul`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.rankOne_perp_smul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The orthogonal vector scales in the same way. -/
theorem rankOne_perp_smul (l : ℂ) (v : Fin 2 → ℂ) : rankOne (perpVec (l • v)) = Complex.normSq l • rankOne (perpVec v) := by
  have : perpVec (l • v) = star l • perpVec v := by
    funext i; fin_cases i <;> simp [perpVec]
  rw [this, rankOne_smul]
  congr 1
  exact Complex.normSq_conj l

end MathlibExt.GeneralLinear
