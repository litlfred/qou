import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-conjecture-four-one-five-two",
  title: "The volume conjecture for the knots 4_1 and 5_2 and for mirror images, with both sides defined for the same polygonal knot",
  tags: ["volume-conjecture", "hyperbolic-volume", "figure-eight", "five-two", "coloured-jones", "two-bridge-knots"],
  lean: {
    ref: "qou:QOU.VolumeConjecture.volumeConjecture_figureEight_fiveTwo",
    validation: "leanok",
  },
  uses: [
    "thm:volume-conjecture-well-posed",
    "thm:figure-eight-complement",
    "thm:five-two-complement",
    "thm:volume-conjecture-figure-eight-borromean",
    "thm:volume-conjecture-five-two",
    "thm:coloured-jones-five-two-braid",
  ],
  foreshadows: ["conj:kashaev-volume-conjecture"],
  cites: ["andersen-hansen2006", "ohtsuki2016"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: `volumeConjecture_figureEight_fiveTwo`. Item 1 is `Word.exists_link_polygon` (every word, every choice of the half twists), item 2 is `colouredJonesR3_mirror` and `volumeConjectureFor_mirror`, items 3 and 4 are `volumeConjectureFor_figureEight` and `volumeConjectureFor_fiveTwo`. Step 1 is `exists_corner_slide`, `Word.exists_link_slide`, `bridge_space`; step 2 is `smul_mem_carrier_closureEdges` (every braid word), `exists_homeomorph_of_agree`, `figureEight_polygon`, `fiveTwo_polygon`, with the lists of moves in `QOU.Core.TwoBridgeMoves`, checked by `decide +kernel`; step 3 is `hasHyperbolicVolume_of_placed`; step 5 is `turn_jonesOp`, `Enhanced.mirror_openInv` and `colouredJones_mirror`. Bean qou-vcdf.",
    },
  ],
});
