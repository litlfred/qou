import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.LintegralWedge

/-
  H4-5b: the WEDGE PAIR — two orthoschemes make a Λ.

      H4-3/H4-4   Vol(chimney (orthoBase R ψ) R)  =  ½ Λ(ψ)        [#4842]
      H4-5b       Vol(chimney (wedge R ψ) R)      =    Λ(ψ)        [HERE]

  `wedge R ψ` is the ISOCELES triangle with apex at the circumcentre, apex
  angle `2ψ`, and its two far vertices ON the circle of radius `R` — one of the
  three pieces the inscribed triangle is cut into by joining the circumcentre
  to the vertices.  The perpendicular from the apex to the opposite chord
  bisects it, and the two halves are `orthoBase R ψ` and its mirror image.

  WHY THIS IS THE STEP THAT PRODUCES A WHOLE `Λ`.  Milnor's subdivision cuts
  an inscribed triangle into SIX orthoschemes, which pair up into three
  wedges; each pair contributes `2 · ½Λ = Λ`.  This file is exactly that
  pairing, done once and for the wedge on the positive-`x` axis.  The factor
  `2` is the mirror symmetry, and it is proved (via measure-preservation of
  `(x,y) ↦ (x,−y)`) rather than asserted by symmetry hand-wave.

  THE DECOMPOSITION IS EXACT, NOT A.E.  `wedge` splits as the disjoint union

      orthoBase  ⊔  (reflection ⁻¹' orthoBase)  ⊔  (the open segment y = 0),

  by the sign of `y`.  The middle segment is a genuine part of the open wedge,
  not an artefact: it is where the perpendicular meets the interior.  It is a
  null set (`wedgeSpine_null`), so it contributes nothing — but it is carried
  explicitly rather than quietly dropped.

  WHAT IS NOT CLAIMED.  Still no ideal tetrahedron, still no triangle
  inscribed in the circle.  `hypVolume_chimney_wedge` is a statement about a
  region of `H³` over one Euclidean isoceles triangle.  Assembling three
  wedges at three different axes into `Λ(α)+Λ(β)+Λ(γ)` is H4-5c and is OPEN;
  it needs rotation-invariance of the base integral, which is NOT proved here
  (see the bean, and `qou-w3eg`).

  ON THE OBTUSE CASE — a correction of scope, recorded here because this file
  is where the pairing lives.  Milnor subdivides from the circumcentre only
  "if all three angles are acute", and the corpus has carried that restriction
  as though the RESULT were in doubt for obtuse triangles.  Numerically it is
  not: `Λ(α)+Λ(β)+Λ(γ)` reproduces the base integral over the inscribed
  triangle to `~1e-17` for obtuse triangles and for the right-triangle
  boundary `α = π/2`, the same as for acute ones.  What degenerates in the
  obtuse case is the SUBDIVISION ARGUMENT (the circumcentre leaves the
  triangle and one wedge must enter with a minus sign), not the identity.
  This is a scope-(a) observation about a proof route, not a scope-(b)
  exclusion of anything.

  Archimedean (ℝ): `cos`, `tan`, `abs`, Lebesgue measure, ordering — §7c.

  -- Ref: [milnor1982] Appendix (the circumcentre subdivision)
  -- Ref: [thurston1978] Ch. 7
  -- Ref: [leitner2026] beans qou-w3eg (H4-5), qou-5gai (H4)
-/

/-!

The earlier steps of this file are a chain of modules under `OrthoschemeWedgePair/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hypVolume_chimney_wedge
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The hyperbolic volume of the chimney over one wedge is `Λ(ψ)`.**

The pairing step of Milnor's subdivision, in three dimensions: two mirror
orthoschemes at `½Λ(ψ)` each.  Three such wedges, at three different axes and
with `ψ` the three inscribed angles, would give `Λ(α)+Λ(β)+Λ(γ)` — that
assembly is H4-5c and is OPEN, because moving a wedge off the positive `x`-axis
needs rotation-invariance of the base integral, which is not proved here.

**Still not a statement about an ideal tetrahedron.** -/
theorem hypVolume_chimney_wedge {R ψ : ℝ} (hR : 0 < R) (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    hypVolume (chimney (wedge R ψ) R) = ENNReal.ofReal (Lob ψ) := by
  rw [hypVolume_chimney_of_subset_disk (measurableSet_wedge R ψ)
      (wedge_subset_disk hψ0 hψ),
    lintegral_wedge hR hψ0 hψ]

end QOU.Archimedean.HyperbolicVolume
