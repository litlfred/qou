import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.OrthoBaseSubsetDisk

/-
  H4-3: the POLAR REDUCTION — the joint between the two ends of `qou-w3eg` H4.

      H4-2  Vol(chimney T R)  =  ∫∫_T dA / (2(R² − x² − y²))        [#4827]
      H4-3  ∫∫_{orthoBase} …  =  ∫₀^ψ −¼ log((cos²φ − cos²ψ)/cos²φ) [HERE]
      H4-4  ∫₀^ψ …            =  ½ Λ(ψ)                              [#4842]

  Composing all three gives `hypVolume_chimney_orthoBase` at the bottom of this
  file: the hyperbolic volume of the chimney over ONE orthoscheme base triangle
  is `½Λ(ψ)`.  That is the first statement in the chain with a three-dimensional
  hyperbolic volume on the left and `Λ` on the right.

  **It is still not a statement about ideal tetrahedra.**  That a chimney over a
  triangle inscribed in the circle IS the ideal tetrahedron of the corresponding
  dihedral angles is Milnor's geometric identification, and it is untouched —
  Mathlib has no ideal tetrahedra.  Assembling six orthoschemes into
  `Λ(α)+Λ(β)+Λ(γ)` is H4-5 and is open; that is where the obtuse case (the
  circumcentre outside the triangle, one piece entering with a MINUS sign) has
  to be faced.

  THE BASE TRIANGLE IS DEFINED IN CARTESIAN COORDINATES, deliberately.  Polar is
  where the computation happens, but a polar-parameterised *definition* would
  assume what has to be proved — that the region is the one Milnor cuts out.
  `orthoBase R ψ` is the open Euclidean triangle with vertices

      (0, 0),  (R cos ψ, 0),  (R cos ψ, R sin ψ),

  i.e. the circumcentre, the foot of the perpendicular to a chord, and the point
  where that chord meets the circle of radius `R`.  `mem_orthoBase_polar` is then
  a THEOREM: in polar coordinates the same region is `0 < φ < ψ`,
  `0 < r < R cos ψ / cos φ` — the description the computation consumes, derived
  rather than posited.

  Note the radial integral is INDEPENDENT OF `R`: with `r₀ = R cos ψ / cos φ`,
  `(R² − r₀²)/R² = (cos²φ − cos²ψ)/cos²φ`.  That is H2's dilation invariance
  showing up in the base integral, and it is why H4-4 could be stated with no
  radius at all.

  Archimedean (ℝ): `cos`, `tan`, `log`, Lebesgue integration, ordering — §7c.

  -- Ref: [milnor1982] Appendix (the circumcentre subdivision)
  -- Ref: [thurston1978] Ch. 7
  -- Ref: [leitner2026] beans qou-w3eg (H4-3), qou-5gai (H4)

The earlier steps of this file are a chain of modules under `OrthoschemePolarReduction/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hypVolume_chimney_orthoBase
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The hyperbolic volume of the chimney over one orthoscheme base triangle
is `½Λ(ψ)`.**

The first statement in this chain with a THREE-dimensional hyperbolic volume on
the left and `Λ` on the right.  H4-2 collapses the solid to its base integral,
H4-3 turns that into Milnor's angular integral, H4-4 evaluates it.

**This is not a statement about an ideal tetrahedron.**  It says that a
particular region of `H³` — the region above the radius-`R` hemisphere over an
open Euclidean right triangle — has hyperbolic volume `½Λ(ψ)`.  That such a
chimney over a triangle INSCRIBED in the circle IS the ideal tetrahedron with
dihedral angles `(α,β,γ)` is Milnor's geometric identification, and it is
untouched: Mathlib has no ideal tetrahedra.  Assembling six of these into
`Λ(α)+Λ(β)+Λ(γ)` is H4-5, also open — and that step is where the obtuse case
(circumcentre outside the triangle, one piece entering with a minus sign) finally
has to be faced. -/
theorem hypVolume_chimney_orthoBase {R ψ : ℝ} (hR : 0 < R) (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    hypVolume (chimney (orthoBase R ψ) R) = ENNReal.ofReal (Lob ψ / 2) := by
  rw [hypVolume_chimney_of_subset_disk (measurableSet_orthoBase R ψ)
      (orthoBase_subset_disk hR hψ0 hψ),
    lintegral_orthoBase hR hψ0 hψ]

end QOU.Archimedean.HyperbolicVolume
