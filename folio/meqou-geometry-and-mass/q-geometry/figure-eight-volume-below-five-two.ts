import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-volume-below-five-two",
  title:
    "$2\\,\\mathrm{Cl}_2(\\pi/3) < 3\\,D(y_1)$: the $4_1$ volume constant is below the $5_2$ one, by Rivin concavity",
  tags: ["hyperbolic-volume", "five-two", "figure-eight", "rivin-concavity"],
  lean: {
    ref: "qou:QOU.Knot.FiveTwoVolumeChord.VOL_4_1_lt_VOL_5_2",
    validation: "leanok",
  },
  uses: [
    "thm:rivin-concavity-one-tetrahedron",
    "lem:five-two-angles-exceed-two-ninths-pi",
    "prop:figure-eight-ideal-triangulation",
    "thm:figure-eight-complement",
    "thm:five-two-complement",
  ],
  cites: ["rivin1994", "thurston1978", "riley1972", "ratcliffe"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Narrative updated on the owner's card choice 'Both remarks (recommended)' (2026-12-07T17:57:49Z, milestone qou-rtxm, PR #13013). Lean: `QOU.Archimedean.KnotComplementVolume.quotientVolume_figureEight` and `quotientVolume_fiveTwo`, conditional on `FigureEightFundamentalDomain` and `FiveTwoFundamentalDomain hu` respectively.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Wording updated on the owner's card 'Merge PRs 13013, 13069 and 13126, and update the volume wording?', choice 'Merge all three, update wording' (2026-12-07T21:42:34Z, milestone qou-rtxm). Both volume identifications are now conditional only on the shared hypothesis `QOU.Archimedean.IdealPoincare.IdealPoincarePolyhedron`: `QOU.Archimedean.KnotComplementPoincare.quotientVolume_figureEight_of_poincare` and `quotientVolume_fiveTwo_of_poincare`. The triangulations, face pairings, edge cycles and cusp conditions are proved (`D41_conditions`, `D52_conditions`).",
    },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "The earlier notes that call Poincaré's polyhedron theorem a hypothesis are out of date: `QOU.Archimedean.IdealPoincareGlobalStep.idealPoincarePolyhedron` proves it for every placed gluing of ideal tetrahedra that satisfies the edge and cusp conditions. The volumes therefore hold with no hypothesis: `QOU.Archimedean.KnotComplementPoincare.quotientVolume_figureEight_proved` and `QOU.Archimedean.KnotComplementPoincare.quotientVolume_fiveTwo_proved` (standard three axioms). The identification of the quotients with the knot complements is proved too (`thm:figure-eight-complement`, `thm:five-two-complement`).",
    },
  ],
});
