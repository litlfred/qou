import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:phase-boundary-variety",
  title: "Phase-boundary variety $\\mathcal{B}$ is Zariski-closed and measure-zero",
  lean: { ref: "qou:QOU.BraidKnot.PhaseBoundaryVariety",
    validation: "not_checked",
  },
  uses: ["def:local-shadow-ordering", "prop:shadow-price-continuity"],
  proofs: ["prf:phase-boundary-variety"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Restated (owner card, group B statement fixes): identically tied pairs and identically zero shadow prices (e.g. (k), (1^k), where u = 0 for every q) are left out of the union, since with them B was all of Q; the statement is restricted to the real realisation on an open Q free of poles, where the conclusion is that B is finite. Over Q_p the absolute-value condition is not a polynomial equation. Lean `PhaseBoundaryVariety` still covers only one pairwise locus over a commutative ring as the zero set of y1^2 - y2^2." },
  ],
  tags: [
    "phase-boundary",
    "zariski-closed",
    "measure-zero",
    "shadow-price",
  ],
});
