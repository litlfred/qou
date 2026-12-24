import QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge.OfShapeGamma

/-!
# `IdealTetrahedronShapeBridge`, step 4 of 5: `hessian_neg_definite_ofShape`

Split from `QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetrahedronShapeBridge.lean`.

Archimedean step: T3 hessian_neg_definite_ofShape
-/

namespace IdealTetrahedronConcavity
open _root_.BlochWignerLobachevsky
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

/-- **The concavity result, transported to shape coordinates.**

The cotangent Hessian is negative definite at the tetrahedron of *every* shape
`z` in the upper half plane — in particular at a substrate shape parameter `z_q`,
once `Im z_q > 0` is supplied.  No new mathematics: `ofShape` plus
`hessian_neg_definite`. -/
theorem hessian_neg_definite_ofShape (z : ℂ) (hz : 0 < z.im)
    {x y : ℝ} (hxy : x ≠ 0 ∨ y ≠ 0) :
    letI t := AngleTriple.ofShape z hz
    (-(Real.cos t.α / Real.sin t.α + Real.cos t.γ / Real.sin t.γ)) * x ^ 2
        + 2 * (-(Real.cos t.γ / Real.sin t.γ)) * x * y
        + (-(Real.cos t.β / Real.sin t.β + Real.cos t.γ / Real.sin t.γ)) * y ^ 2 < 0 :=
  hessian_neg_definite (AngleTriple.ofShape z hz) hxy

end IdealTetrahedronConcavity
