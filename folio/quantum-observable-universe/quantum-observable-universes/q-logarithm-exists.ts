import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-logarithm-exists",
  title: "Existence and uniqueness of the $q$-logarithm as the inverse series of $\\exp_q$",
  lean: { ref: "qou:QOU.QLogarithm.exists_in_shuffle_hopf",
    validation: "not_checked",
  },
  uses: [
    "def:q-logarithm",
    "prop:q-exponential-exists",
  ],
  proofs: ["prf:q-logarithm-exists"],
  tags: ["existence", "q-logarithm", "primitive", "hopf-algebra"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QLogarithm.exists_in_shuffle_hopf proves only that the structure QLogarithm is inhabited, by a degenerate witness on an arbitrary nonempty type; the compositional inverse of $\\exp_q$ stated here is not formalised. The statement reads the $q$-logarithm of def:q-logarithm as the compositional inverse power series of $\\exp_q$, since $\\log_q \\circ \\exp_q$ is not defined for a primitive and a grouplike of $\\mathcal{H}_q$." },
  ],
});
