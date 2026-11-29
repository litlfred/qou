import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-logarithm-exists",
  title: "Existence of the $q$-logarithm primitive",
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
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QLogarithm.exists_in_shuffle_hopf proves only that the structure QLogarithm is inhabited, by a degenerate witness on an arbitrary nonempty type; the existence and uniqueness of a primitive $\\log_q$ with $\\log_q \\circ \\exp_q = \\mathrm{id}$ in $\\mathcal{H}_q$ are not formalised." },
  ],
});
