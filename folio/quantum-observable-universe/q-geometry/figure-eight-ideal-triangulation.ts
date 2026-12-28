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
    ref: "qou:QOU.Knot.FigureEightTri.figure_eight_triangulation_every_item",
    validation: "leanok",
  },
  uses: [
    "prop:ideal-gluing-presentation",
    "thm:kummer-bloch-wigner-identity",
    "prop:figure-eight-kashaev-habiro-reading",
    "thm:ideal-tetrahedron-volume",
    "thm:figure-eight-complement",
  ],
  cites: ["thurston1978", "riley1972", "ratcliffe"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Knot.FigureEightTri.figure_eight_triangulation_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"that is a one-line computation and not stated in the formalisation.\". Not stated in the formalisation." },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Narrative updated on the owner's card choice 'Both remarks (recommended)' (2026-12-07T17:57:49Z, milestone qou-rtxm, PR #13013). Lean: `QOU.Archimedean.KnotComplementVolume.quotientVolume_figureEight` (lean/QOU/Transcendental/MassTheory/KnotComplementVolume/QuotientVolumeFigureEight.lean; group theory in lean/QOU/Core/RileyKnotGroups.lean) proves `quotientVolume rileyGroup₄₁ = ofReal VOL_4_1`, where `quotientVolume` is the covolume of Riley's holonomy group for the hyperbolic measure, conditional on the named class `FigureEightFundamentalDomain` (T₁ ∪ T₂ is a fundamental domain; Poincaré's polyhedron theorem, not formalised; no instance). Face pairings and edge cycles: `QOU.Core.RileyParabolicRepresentation`. Cited, not formalised: Riley's faithfulness theorem, Thurston's hyperbolisation, Mostow rigidity.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Wording updated on the owner's card 'Merge PRs 13013, 13069 and 13126, and update the volume wording?', choice 'Merge all three, update wording' (2026-12-07T21:42:34Z, milestone qou-rtxm). The named fundamental-domain class is now derived from the one shared hypothesis `QOU.Archimedean.IdealPoincare.IdealPoincarePolyhedron` (Poincaré's polyhedron theorem, ideal form; no instance; lean/QOU/Transcendental/MassTheory/IdealPoincarePolyhedron.lean). Lean: `QOU.Archimedean.KnotComplementPoincare.figureEightFundamentalDomain_of_poincare` (instance) and `quotientVolume_figureEight_of_poincare` (lean/QOU/Transcendental/MassTheory/KnotComplementPoincare/FigureEightVolume.lean). Proved without hypothesis: the triangulation in Riley's coordinates (`QOU.Core.RileyIdealTriangulations`), face pairings as words in X, Y with edge holonomies 1 and pairing group equal to Riley's image (`QOU.Core.RileyPoincareWords`, `pairGroup₄₁`), and the angle, edge, cusp and consistency conditions `D41_conditions`. Cited, not formalised: Poincaré's polyhedron theorem (Ratcliffe §11.2), Riley's faithfulness theorem, Thurston's hyperbolisation, Mostow rigidity.",
    },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "The earlier notes that call Poincaré's polyhedron theorem a hypothesis are out of date: `QOU.Archimedean.IdealPoincareGlobalStep.idealPoincarePolyhedron` proves it for every placed gluing of ideal tetrahedra that satisfies the edge and cusp conditions. The volumes therefore hold with no hypothesis: `QOU.Archimedean.KnotComplementPoincare.quotientVolume_figureEight_proved` (standard three axioms). Still cited: the identification of the quotient with the knot complement.",
    },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "The identification of the quotient with the knot complement is now proved too (issue #20802): `QOU.Core.FigureEightComplement.figureEight_complement`, stated in thm:figure-eight-complement.",
    },
  ],
});
