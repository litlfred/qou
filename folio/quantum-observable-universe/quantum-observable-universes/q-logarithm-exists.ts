import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-logarithm-exists",
  renamedFrom: ["prop:q-logarithm-exists"],
  tracking: ["qou-6o9r"],
  title: "Existence and uniqueness of the $q$-logarithm as the inverse series of $\\exp_q$",
  lean: { ref: "qou:QOU.QLogarithm.exists_in_shuffle_hopf",
    validation: "not_checked",
  },
  uses: [
    "def:q-logarithm",
    "prop:q-exponential-exists",
  ],
  tags: ["existence", "q-logarithm", "primitive", "hopf-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Restated as a conjecture (result-completeness case b, bean qou-6o9r) after the proof-narrative-lean-equiv review by agent:rc-drain-nz-2026-12-07 found the Lean vacuous: the Lean declaration proves only that the record QLogarithm is inhabited, by a degenerate witness unrelated to exp_q. The statement is classical (compositional inversion of a series with linear coefficient 1) and the argument in rem:q-logarithm-exists-argument is complete, so this is a placeholder for a proof: formalising it returns the block to a proposition." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QLogarithm.exists_in_shuffle_hopf proves only that the structure QLogarithm is inhabited, by a degenerate witness on an arbitrary nonempty type; the compositional inverse of $\\exp_q$ stated here is not formalised. The statement reads the $q$-logarithm of def:q-logarithm as the compositional inverse power series of $\\exp_q$, since $\\log_q \\circ \\exp_q$ is not defined for a primitive and a grouplike of $\\mathcal{H}_q$." },
  ],
});
