import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeLawOfSines

/-!
# `FiveTwoVolumeConstant`, step 7 of 18: `fiveTwoTriangulation_tet_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoTriangulation_tet_zero
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-! ### The 5₂ triangulation, as a defined object

`QOU/MathlibExt/IdealTriangulation.lean` supplies the layer that was missing:
an `IdealTetrahedron` (a shape in the upper half plane) and an
`IdealTriangulation` (finitely many of them) with a `volume`.  Against that,
the statements below are theorems about a **defined object**, not sentences with
no subject.

⚠ Still nothing about `S³ ∖ 5₂`.  Connecting an `IdealTriangulation` to a knot
complement is Thurston hyperbolisation plus Mostow rigidity, and needs hyperbolic
3-manifolds, which neither Mathlib nor QOU has.  See that file's header. -/

/-- The 5₂ ideal tetrahedron: shape `y₁`. -/
noncomputable def fiveTwoTet : QOU.MathlibExt.IdealTetrahedron :=
  .ofIm fiveTwoShape fiveTwoShape_im_pos

/-- **The 5₂ ideal triangulation**, with SnapPy's actual shapes.

⚠ **CORRECTION (2026-08-09).**  An earlier version of this file defined the
triangulation as `const 3 fiveTwoTet` — three tetrahedra all of shape `y₁`.
**That is wrong**, and SnapPy says so: `Manifold('5_2').tetrahedra_shapes` gives

    tet 0 : 0.78492014550 + 1.30714127868i   = y₁
    tet 1 : 0.12256116688 + 0.74486176662i   = 1/(1 − y₁)   ← NOT y₁
    tet 2 : 0.78492014550 + 1.30714127868i   = y₁

The middle tetrahedron carries the *second edge parameter* of `y₁`, not `y₁`.

The volume claim survives — but as a **theorem now, not an assumption**: the
relabelling `z ↦ 1/(1−z)` cyclically permutes the three dihedral angles
(`IdealTetrahedron.rotate_angles`), so `Λ(θ₁)+Λ(θ₂)+Λ(θ₃)` is unchanged
(`volume_rotate`).  That is why `Vol = 3·D(y₁)` despite the shapes differing.

Recorded because the earlier version was a guess that happened to give the right
number for a reason it did not state. -/
noncomputable def fiveTwoTriangulation : QOU.MathlibExt.IdealTriangulation 3 :=
  ⟨![fiveTwoTet, fiveTwoTet.rotate, fiveTwoTet]⟩

@[simp] theorem fiveTwoTriangulation_tet_zero :
    fiveTwoTriangulation.tet 0 = fiveTwoTet := rfl

end QOU.Knot.FiveTwoVolume
