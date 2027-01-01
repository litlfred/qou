import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:figure-eight-borel-all-singularities",
  renamedFrom: ["meqou-annexes:thm:figure-eight-borel-all-singularities"],
  title:
    "All singularities of the Borel transform of the $4_1$ state integral, with integer Stokes constants",
  lean: {
    ref: "qou:QOU.QCalculus.FigureEightResurgence.figureEight_borel_singularities",
    validation: "leanok",
  },
  uses: ["thm:figure-eight-borel-singularity", "prop:figure-eight-stokes-leading"],
  cites: [
    "fantini-wheeler2024",
    "garoufalidis-gu-marino2021",
    "garoufalidis-gu-marino2023peacock",
  ],
  proofs: ["prf:figure-eight-borel-all-singularities"],
  tags: [
    "figure-eight",
    "state-integral",
    "resurgence",
    "borel-transform",
    "stokes-constant",
    "q-series",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Proved in Lean with no sorry and no axiom beyond the standard three (bean qou-b5s2, issue #21209). " +
        "Module: lean/QOU/Transcendental/QCalculus/FigureEightResurgence/AllSingularities.lean. " +
        "The general theorem is Complex.CauchyHeine.exists_further_singularities. " +
        "The first values of p_n and s_n are QCalculus.FigureEightStokesQSeries.four_jumps, over any commutative ring. " +
        "In Lean the volume enters as 2 Cl_2(pi/3).",
    },
  ],
});
