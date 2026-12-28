import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-link-markov-traces-and-schur-weights",
  title: "Markov traces of the two strand torus words, two step Markov stabilisation, the Schur partition of unity on the four strand Hecke algebra, and the dependence of the Weinberg ratio on the trace convention",
  lean: { ref: "qou:QOU.StandardModel.TorusLinkElectroweakSchurRatio.traceT42H4_eq_zD_sq_mul_T24" },
  uses: ["def:w-boson", "def:z-boson"],
  tags: ["markov-trace", "hecke-algebra", "schur-element", "weinberg-angle"],
  proofs: ["prf:torus-link-markov-traces-and-schur-weights"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers TorusLinkElectroweakSchurRatio. Any commutative ring; nonvanishing as unit hypotheses. Sorry-free, no measured value." },
  ],
});
