import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-exponential-taylor",
  of: "prop:q-exponential-taylor",
  title: "Proof of Taylor series of $\\exp_q$ (archimedean)",
  uses: ["prop:q-exponential-taylor", "meqou-foundations:def:q-exponential"],
  lean: { ref: "qou:QOU.Core.QExponentialCoefficients.jacksonDeriv_eq_self_iff" },
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The $q$-heat kernel and its Gaussian core ([$q$-Gaussian solves the $q$-heat equation](#prop:q-gaussian-solves-q-heat)) are therefore well-defined at the physical value of $q$, avoiding any $|q| \\le 1$ restriction." },
    { kind: "note", date: "2026-12-07", body: "Rewritten for the 2026-11-15/11-21 QA objection: the coefficient step is now formalised over a commutative ring (QOU.Core.QExponentialCoefficients), the q > 1 convergence is QOU.qExponentialTaylor, and the unsupported |q| = 1 claim is dropped." },
  ],
});
