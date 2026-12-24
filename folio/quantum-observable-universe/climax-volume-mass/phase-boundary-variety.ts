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
    { kind: "note", date: "2026-12-07", body: "Identically tied pairs and identically zero shadow prices (e.g. (k), (1^k), where u = 0 for every q) are left out of the union, since with them B would be all of Q. Over Q_p the absolute-value condition is not a polynomial equation, so the statement is set in the real realisation. Lean matches the statement: PhaseBoundaryVariety takes a finite index set of partitions, shadow prices $y_\\lambda = P_\\lambda / D_\\lambda$ with real polynomials and $D_\\lambda$ nonzero on $Q$, encodes $y_{\\lambda_1}^2 \\not\\equiv y_{\\lambda_2}^2$ as tieDiff $\\neq 0$ and $u_\\lambda \\not\\equiv 0$ as $P_\\lambda \\neq 0$, and proves $\\mathcal{B}$ finite and of Lebesgue measure zero; tied_of_tieDiff_eq_zero shows identically tied pairs are tied at every point of $Q$. Zariski-closedness is the finiteness (a finite subset of $\\mathbb{R}$ is Zariski-closed) and is not stated separately." },
  ],
  tags: [
    "phase-boundary",
    "zariski-closed",
    "measure-zero",
    "shadow-price",
  ],
});
