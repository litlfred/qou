import QOU.Transcendental.MassTheory.OrthoschemeRotation.LintegralWedgeAt

/-
  H4-5c-i: ROTATION INVARIANCE — the wedge at an arbitrary axis.

      H4-5b   Vol(chimney (wedge R ψ) R)          =  Λ(ψ)     [positive x-axis]
      H4-5c-i Vol(chimney (wedgeAt R θ ψ) R)      =  Λ(ψ)     [any axis θ]

  This is the piece H4-5b named as its blocker.  Milnor's subdivision produces
  three wedges at three DIFFERENT axes; H4-5b evaluates one wedge, but only on
  the positive `x`-axis, because that is where `orthoBase` sits.  Moving it off
  that axis is what this file supplies.

  WHY A DETERMINANT AND NOT AN ISOMETRY.  `ℝ × ℝ` carries the PRODUCT (sup)
  norm, not the Euclidean one, so a rotation is *not* a `LinearIsometryEquiv`
  here and the inner-product-space volume lemmas do not apply.  What is true —
  and is all that volume needs — is that `det = 1`, which is norm-independent.
  So the route is `Measure.map_linearMap_addHaar_eq_smul_addHaar` with
  `det_rotL`, computed through `Module.Basis.finTwoProd` as `cos²θ + sin²θ`.

  THE DEFINITION IS CARTESIAN, as `orthoBase`'s and `wedge`'s are, and for the
  same reason: defining `wedgeAt` as `rotL θ '' wedge` would make the rotation
  a definition rather than a theorem, and the whole point of this file is that
  the rotation is where the content is.  `wedgeAt R θ ψ` is cut out by dot
  products against the rotated frame

      u = (cos θ, sin θ),   v = (−sin θ, cos θ),

  and `wedgeAt_eq_image` is the THEOREM that this is the rotated wedge.  It
  rests on `inner_u_rot` / `inner_v_rot`: rotating by `θ` and then projecting
  onto the `θ`-frame returns the original coordinates.

  WHAT THIS FILE DOES *NOT* DO.  It does not perform Milnor's subdivision —
  that a triangle INSCRIBED in the circle is the union, up to null sets, of
  three `wedgeAt`s whose half-angles are its three inscribed angles and whose
  axes point at the three side-midpoints.  This file removes the
  infrastructural obstacle in front of that step; the step itself is
  `QOU.Archimedean.OrthoschemeTiling`
  (`milnorWedges_ae_eq_inscribedTriangle`, H4-5c-ii(b)), with the Λ-sum on the
  union in `QOU.Archimedean.OrthoschemeLambdaSum` (H4-5c-ii(a)).  Nothing here,
  or there, is a statement about ideal tetrahedra.

  Archimedean (ℝ): `cos`, `sin`, Lebesgue measure, ordering — §7c.

  -- Ref: [milnor1982] Appendix (the circumcentre subdivision)
  -- Ref: [thurston1978] Ch. 7
  -- Ref: [leitner2026] beans qou-w3eg (H4-5), qou-5gai (H4)
-/

/-!

The earlier steps of this file are a chain of modules under `OrthoschemeRotation/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hypVolume_chimney_wedgeAt
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The hyperbolic volume of the chimney over a wedge at any axis is `Λ(ψ)`.**

H4-5b's value, freed from the positive `x`-axis.  This is what an assembly of
three wedges at three different axes would consume.

**Still not a statement about an ideal tetrahedron**, and H4-5c is still open:
what remains is showing that a triangle inscribed in the circle *is* the union
of three such wedges up to null sets. -/
theorem hypVolume_chimney_wedgeAt {R θ ψ : ℝ} (hR : 0 < R) (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    hypVolume (chimney (wedgeAt R θ ψ) R) = ENNReal.ofReal (Lob ψ) := by
  rw [hypVolume_chimney_of_subset_disk (measurableSet_wedgeAt R θ ψ)
      (wedgeAt_subset_disk hψ0 hψ),
    lintegral_wedgeAt hR hψ0 hψ]

end QOU.Archimedean.HyperbolicVolume
