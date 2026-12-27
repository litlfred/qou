import QOU.Transcendental.MassTheory.IdealGluingQuotient.VecHomeo
import QOU.Transcendental.SimplexGluing.Space
import QOU.Core.IdealTetHermitianFaces
import Mathlib.Topology.MetricSpace.Isometry

/-!
# Ideal tetrahedra in `ℍ³` with given angles

The standard ideal tetrahedron with angles `a 0, a 1, a 2` has the vertices `∞`, `1`, `e^{2 i a₂}` and
`e^{2 i (a₂ + a₀)}`. It is the set where four functions `tetFace a k`, one for each face, are
nonnegative. An ideal tetrahedron with these angles, parametrised by a simplex without its vertices, is
the image of the standard one under an isometry of `ℍ³`.

Definitions only.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.IdealTetHermitianFaces
open QOU.Core.SimplexGluing QOU.FluidDynamics

/-- **The faces of the standard ideal tetrahedron.** The face `k` is opposite the vertex `k`, and
`tetFace a k` is positive on the side of the tetrahedron. -/
noncomputable def tetFace (a : Fin 3 → ℝ) (k : Fin 4) (y : H3) : ℝ :=
  (tetForms ((Complex.exp ((0 : ℝ) * Complex.I)).re, (Complex.exp ((0 : ℝ) * Complex.I)).im)
    ((Complex.exp ((0 + 2 * a 2 : ℝ) * Complex.I)).re,
      (Complex.exp ((0 + 2 * a 2 : ℝ) * Complex.I)).im)
    ((Complex.exp ((0 + 2 * a 2 + 2 * a 0 : ℝ) * Complex.I)).re,
      (Complex.exp ((0 + 2 * a 2 + 2 * a 0 : ℝ) * Complex.I)).im) k).eval (emb (vecHomeo y).1)

/-- **An ideal tetrahedron in `ℍ³` with the angles `a`**, parametrised by the simplex without its
vertices, so that faces go to faces. -/
def IsIdealTet (a : Fin 3 → ℝ) (φ : Point (Fin 4) ℝ 2 → H3) : Prop :=
  ∃ (f : H3 ≃ᵢ H3) (e : Point (Fin 4) ℝ 2 ≃ₜ {y : H3 // ∀ k, 0 ≤ tetFace a k y}),
    ∀ x, φ x = f (e x).1 ∧ ∀ k, x.coord k = 0 ↔ tetFace a k (e x).1 = 0

end QOU.HyperbolicVolume.Angled
