import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration invariant_functional_unique proves that a descent-compatible family of linear functionals is a scalar multiple of the Frobenius trace, given a Schur-type condition at level zero as hypothesis; existence of the state, its normalisation and positivity, and $G_q$-invariance are not formalised." },
  ],
  label: "prop:vacuum-state",
  examples: ["ex:vacuum-state-su2"],
  title: "Existence and Uniqueness of the Vacuum State",
  tags: ["vacuum-state", "invariant", "frobenius-trace"],
  lean: { ref: "qou:QOU.Torsion.invariant_functional_unique",
    validation: "not_checked",
  },
  uses: [
    "def:direct-limit-algebra",
    "def:quantum-gauge-group",
    "lem:descent",
  ],
  proofs: ["prf:vacuum-state"],
});
