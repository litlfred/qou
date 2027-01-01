import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fivetwo-stokes-connection",
  renamedFrom: ["meqou-annexes:thm:fivetwo-stokes-connection"],
  title:
    "The Stokes matrix $S^{+}$ of $5_2$ connects its state integral with that of the mirror image",
  lean: {
    ref: "qou:QOU.QCalculus.FiveTwoConnection.fiveTwo_connection",
    validation: "leanok",
  },
  uses: ["prop:fivetwo-stokes-unimodular", "thm:figure-eight-borel-singularity"],
  cites: [
    "garoufalidis-gu-marino2023peacock",
    "garoufalidis-kashaev2017",
    "andersen-kashaev2014",
  ],
  proofs: ["prf:fivetwo-stokes-connection"],
  tags: [
    "five-two",
    "state-integral",
    "stokes-matrix",
    "connection-matrix",
    "q-series",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Proved in Lean with no sorry and no axiom beyond the standard three (bean qou-b5s2, issue #21209). " +
        "Module: lean/QOU/Transcendental/QCalculus/FiveTwoConnection.lean. " +
        "The sum over residues for A + D = 3 is Complex.Faddeev.powLine_eq, the bilinear formula Complex.Faddeev.coef2_resFun_eq, " +
        "the law of E_2 Complex.Faddeev.eisenstein_S. " +
        "The formal identity is QCalculus.FiveTwoStokesQSeries.stokesPlus_connection, over any commutative ring. " +
        "In Lean the matrix product is written out for the three columns.",
    },
  ],
});
