import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-ideal-triangulation",
  title:
    "Two regular ideal tetrahedra: the $4_1$ gluing equations reduce to $w^2 - w + 1 = 0$ and the volume is $2\\,\\mathrm{Cl}_2(\\pi/3)$",
  tags: [
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "gluing-equations",
    "figure-eight",
    "eisenstein",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightTri.figureEightTriangulation_volume",
    validation: "leanok",
  },
  uses: [
    "thm:kummer-bloch-wigner-identity",
    "prop:figure-eight-kashaev-habiro-reading",
  ],
  cites: ["thurston1978", "milnor1982", "riley1972", "ratcliffe"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Narrative updated on the owner's card choice 'Both remarks (recommended)' (2026-12-07T17:57:49Z, milestone qou-rtxm, PR #13013). Lean: `QOU.Archimedean.KnotComplementVolume.quotientVolume_figureEight` (lean/QOU/Transcendental/MassTheory/KnotComplementVolume/QuotientVolumeFigureEight.lean; group theory in lean/QOU/Core/RileyKnotGroups.lean) proves `quotientVolume rileyGroup₄₁ = ofReal VOL_4_1`, where `quotientVolume` is the covolume of Riley's holonomy group for the hyperbolic measure, conditional on the named class `FigureEightFundamentalDomain` (T₁ ∪ T₂ is a fundamental domain; Poincaré's polyhedron theorem, not formalised; no instance). Face pairings and edge cycles: `QOU.Core.RileyParabolicRepresentation`. Cited, not formalised: Riley's faithfulness theorem, Thurston's hyperbolisation, Mostow rigidity.",
    },
  ],
});
