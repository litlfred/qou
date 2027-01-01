import QOU.Transcendental.MathlibExt.IdealLimit
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# The volume integral of an ideal tetrahedron, step 1 of 14: `area_perpVec`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.area_perpVec`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- A vector that forms a basis with a given one. -/
noncomputable def perpVec (v : Fin 2 → ℂ) : Fin 2 → ℂ := ![-star (v 1), star (v 0)]

/-- A nonzero vector and its orthogonal vector are a basis. -/
theorem area_perpVec {v : Fin 2 → ℂ} (hv : v ≠ 0) : area v (perpVec v) ≠ 0 := by
  intro h
  have h' : v 0 * star (v 0) + v 1 * star (v 1) = 0 := by simpa [area, perpVec] using h
  change v 0 * (starRingEnd ℂ) (v 0) + v 1 * (starRingEnd ℂ) (v 1) = 0 at h'
  rw [Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, Complex.ofReal_eq_zero] at h'
  have h0 := Complex.normSq_nonneg (v 0)
  have h1 := Complex.normSq_nonneg (v 1)
  refine hv (funext fun i => ?_)
  fin_cases i
  · exact Complex.normSq_eq_zero.1 (show Complex.normSq (v 0) = 0 by linarith)
  · exact Complex.normSq_eq_zero.1 (show Complex.normSq (v 1) = 0 by linarith)

end MathlibExt.GeneralLinear
