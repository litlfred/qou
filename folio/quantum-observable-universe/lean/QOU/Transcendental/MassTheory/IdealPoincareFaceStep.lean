/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.PlacedTetSides
import QOU.Core.GluingPermSign
import QOU.Transcendental.MassTheory.PlacedTets.FaceStep
import QOU.Transcendental.MassTheory.IdealPoincareFaceStep.ChimneyOrientation

/-!
# The face step of Poincaré's polyhedron theorem for a placed ideal gluing

For a placed family of ideal tetrahedra satisfying the hypotheses
`PlacedIdealGluing.Conditions` of `IdealPoincarePolyhedron`, the face-pairing element
`pair i k` carries the outer side of face `k` of tetrahedron `i` onto the inner side of the
partner face: for every `p ∈ H³`,

  `pair i k · p` is on the inner side of face `(partner i k)` of its tetrahedron
  ⟺ `p` is on the outer side of face `k` of tetrahedron `i`.

So the two tetrahedra glued along a face lie on opposite sides of it, which is milestone P1
of `docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`. The face of tetrahedron `j`
opposite its vertex `f` is the zero set of the geodesic-plane form
`(g_j⁻¹)* (tetForms … f) g_j⁻¹` whose positive side contains the tetrahedron
(`PlacedIdealTetHalfSpaces.placedIdealTet_eq_halfSpaces`); the vertices
`p = e^{iθ}` are written through `Complex.exp`, as in `stdVertexOf`.

The proof is the ring algebra of `QOU.Core.PlacedTetSides.faceStep` (the face form of three
ideal vertices is alternating and `SL(2)`-invariant; an odd relabelling flips the side), fed
with the one archimedean input that each chimney is positively oriented,
`orient = 8 sin α sin β sin γ · i` (`orient4_stdV_exp`), and `|e^{iθ}| = 1`.

Archimedean (ℝ): `exp`, `sin`, `π` — §7c.

Archimedean step: T3 faceStep_of_conditions

-- Ref: [ratcliffe] §11.2 (Poincaré's fundamental polyhedron theorem: the side pairing
-- condition); [epstein-petronio1994] ; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.IdealPoincare

open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.GeodesicHermitianForm
open QOU.Core.GeodesicHermitianMobius QOU.Core.IdealTetHermitianFaces QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Archimedean.IdealPoincareFaceStep Real

namespace PlacedIdealGluing

/-- **The face step.** For a placed ideal gluing satisfying the Poincaré conditions, the face
pairing `pair i k` carries the outer side of face `k` of tetrahedron `i` onto the inner side
of the partner face. -/
theorem faceStep_of_conditions {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    (i : Fin n) (k : Fin 4) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    0 < (pullSL (tetForms
        ((Complex.exp (D.t (D.partner i k).1 * Complex.I)).re,
          (Complex.exp (D.t (D.partner i k).1 * Complex.I)).im)
        ((Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 : ℝ) *
            Complex.I)).im)
        ((Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 +
            2 * D.α (D.partner i k).1 : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 +
            2 * D.α (D.partner i k).1 : ℝ) * Complex.I)).im)
        (D.partner i k).2) (D.g (D.partner i k).1)⁻¹).eval
          (emb (poincareExt (D.pair i k) p)) ↔
      (pullSL (tetForms
        ((Complex.exp (D.t i * Complex.I)).re, (Complex.exp (D.t i * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).im)
        k) (D.g i)⁻¹).eval (emb p) < 0 :=
  D.faceStep_of_faces hC.faces i k hp

end PlacedIdealGluing

end QOU.Archimedean.IdealPoincare
