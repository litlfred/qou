import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsIsModel

/-!
# Bring's curve is triangulated by 24 vertices, 90 edges and 60 triangles

Archimedean step: T3 `bring_curve_homeo`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology MvPolynomial
open scoped Manifold ContDiff
open QOU.Brings.QuinticRoots
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- **Bring's curve is triangulated by the 24 vertices, 90 edges and 60 triangles of `Bring.bring`.**
Every compact Riemann surface embedded in `ℙ⁴` as the locus `∑ zᵢ = ∑ zᵢ² = ∑ zᵢ³ = 0` is homeomorphic
to the realisation of the triangulation. -/
theorem bring_curve_homeo (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    Nonempty (CentralExtension.Cech.Bring.bring.Surf ≃ₜ X.X) := by
  obtain ⟨E, hE⟩ := exists_isModel hX
  exact hE.homeo

end QOU.Brings.CurveChambers
