import QOU.Transcendental.MathlibExt.KhesinClosed.Det3Map.Det3EqBasisDet

/-!
# The triple product and linear maps: `det3_map`

One step towards `det3_columns`; see `Det3Map.lean`.

Archimedean step: T2 det3_map
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- A linear map multiplies the triple product by its determinant. -/
lemma det3_map (f : E3 →ₗ[ℝ] E3) (p q v : E3) :
    det3 (f p) (f q) (f v) = LinearMap.det f * det3 p q v := by
  have h1 := det3_eq_basis_det (f ∘ ![p, q, v])
  rw [Module.Basis.det_comp, ← det3_eq_basis_det] at h1
  exact h1

end MathlibExt.KhesinClosed
