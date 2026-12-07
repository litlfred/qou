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
  ],
  cites: ["rivin1994", "thurston1978", "riley1972"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Narrative updated on the owner's card choice 'Both remarks (recommended)' (2026-12-07T17:57:49Z, milestone qou-rtxm, PR #13013). Lean: `QOU.Archimedean.KnotComplementVolume.quotientVolume_figureEight` and `quotientVolume_fiveTwo`, conditional on `FigureEightFundamentalDomain` and `FiveTwoFundamentalDomain hu` respectively.",
    },
  ],
});
