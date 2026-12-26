import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-link-schur-weinberg-ratios",
  title: "Convention-D Markov traces of the torus-link carriers: strand-rank invariance and the custodial value of the Weinberg ratio",
  lean: { ref: "qou:QOU.StandardModel.TorusLinkElectroweakSchurRatio.linkStabilized_T42_eq_T24" },
  uses: ["prop:weinberg-dressing-exponent-step"],
  tags: ["electroweak", "weinberg-angle", "markov-trace", "torus-link"],
  proofs: ["prf:torus-link-schur-weinberg-ratios"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers TorusLinkElectroweakSchurRatio (bean qou-vexf, Gate 2). Commutative ring; Ring.inverse with IsUnit hypotheses, so over a field these read as divisions. Sorry-free, no measured value." },
  ],
});
