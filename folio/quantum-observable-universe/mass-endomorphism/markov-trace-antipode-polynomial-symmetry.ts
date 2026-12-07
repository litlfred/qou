import { proposition } from "../../schema/builders";

/**
 * Anti-self-reciprocity of p(q) = q^20 + q^18 + 2q^12 - 2q^8 - q^2 - 1,
 * once proposed as the numerator of a proton Markov-trace closed form:
 * q^20 · p(1/q) = -p(q). Checked symbolically in
 * `computations/probes/poly_q_proof_probe.py`.
 */
export default proposition({
  label: "prop:markov-trace-antipode-polynomial-symmetry",
  title:
    "Anti-self-reciprocity $q^{20} p(1/q) = -p(q)$ of the proton closed-form numerator",
  uses: [],
  cites: ["wenzl1988", "hoefsmit1974", "kassel1995"],
  computation: {
    engine: "sympy",
    script: "computations/probes/poly_q_proof_probe.py",
    witness: ["computations/probes/poly-q-proof.witness.json"],
    status: "verified",
    requires: ["sympy"],
  },
  lean: {
    ref: "qou:QOU.BraidKnot.markovTraceAntipodePolynomialSymmetry",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement restricted to the polynomial identity (owner approved). Removed from the statement: the claimed equivalence with tr_M(B_p)(1/q) = -tr_M(B_p)(q), which rests on the unproved identification of tr_M(B_p) with p(q)/(12 q^10); the 'Categorical interpretation' section, whose Hopf-antipode descent and S^2 acting as q <-> q^{-1} claims are false; and the generalisation conjecture built on them (see git history of this file). The Lean theorem markovTraceAntipodePolynomialSymmetry proves exactly the restricted identity." },
  ],
  tags: [
    "markov-trace",
    "hopf-antipode",
    "frobenius-integral",
    "polynomial-symmetry",
    "anti-self-reciprocal",
    "closed-form",
  ],
});
