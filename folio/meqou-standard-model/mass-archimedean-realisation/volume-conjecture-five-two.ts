import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-conjecture-five-two",
  title: "The volume conjecture for the knot 5_2",
  tags: ["volume-conjecture", "kashaev", "five-two", "coloured-jones", "hyperbolic-volume"],
  lean: {
    ref: "qou:QOU.Mass.FiveTwoVolume.volume_conjecture_fiveTwo_diagram",
    validation: "leanok",
  },
  uses: [
    "conj:kashaev-volume-conjecture",
    "thm:coloured-jones-twist-knots",
    "meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture",
    "meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero",
    "thm:five-two-complement",
    "prop:five-two-volume-constant",
    "prop:figure-eight-volume-below-five-two",
  ],
  cites: ["ohtsuki2016", "kashaev1997", "murakami-murakami2001"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: `QOU.Mass.FiveTwoVolume.volume_conjecture_fiveTwo_diagram` proves both parts with no citation and no hypothesis. The steps are the modules of `QOU/Transcendental/MassTheory/FiveTwoVolume/`; step 2 is `fiveTwo_single` (every commutative ring with $q^N = 1$) and `remainder_bound`, step 3 `tendsto_norm_strange`, steps 4 and 5 `single_sum_limit`, step 6 `two_pi_re_phase`. The invariant is the state sum of the twist knot diagram `twistKnot 2`. The same statement for the closed braid $\\sigma_1^3\\sigma_2\\sigma_1^{-1}\\sigma_2$ is `QOU.Knot.FigureEightVolume.volume_conjecture_fiveTwoBraid`.",
    },
  ],
});
