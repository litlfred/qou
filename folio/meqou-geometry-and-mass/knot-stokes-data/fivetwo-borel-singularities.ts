import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fivetwo-borel-singularities",
  renamedFrom: ["meqou-annexes:thm:fivetwo-borel-singularities"],
  title:
    "All singularities of the Borel transforms of the $5_2$ state integrals, with integer Stokes constants",
  lean: {
    ref: "qou:QOU.QCalculus.FiveTwoResurgence.fiveTwo_borel",
    validation: "leanok",
  },
  uses: [
    "thm:fivetwo-stokes-connection",
    "prop:fivetwo-stokes-unimodular",
    "thm:figure-eight-borel-all-singularities",
    "prop:five-two-volume-constant",
  ],
  cites: [
    "fantini-wheeler2024",
    "garoufalidis-gu-marino2023peacock",
    "andersen-kashaev2014",
  ],
  proofs: ["prf:fivetwo-borel-singularities"],
  tags: [
    "five-two",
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
        "Module: lean/QOU/Transcendental/QCalculus/FiveTwoResurgence/FiveTwoBorel.lean. " +
        "FiveTwoResurgence.fiveTwo_hypotheses shows that the critical point, the two entire continuations and the radius exist. " +
        "The relations between the integer series are QCalculus.FiveTwoStokesQSeries.jump_relations, over any commutative ring. " +
        "The general theorem on several saddle points is in lean/QOU/Transcendental/MathlibExt/CauchyHeine. " +
        "The leading coefficient at the real saddle point is FiveTwoResurgence.third_lead, the volume in the exponent is FiveTwoResurgence.expo_volume.",
    },
  ],
});
