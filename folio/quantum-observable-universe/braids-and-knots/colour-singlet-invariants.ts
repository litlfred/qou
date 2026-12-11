import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-singlet-invariants",
  title: "The colour singlets of $V^{\\otimes 3}$ are exactly the $U_q(\\mathfrak{gl}_3)$-invariants",
  lean: {
    ref: "qou:QOU.Braiding.JimboGl3Singlet.invariants_eq_line",
    validation: "not_checked",
  },
  uses: ["prop:colour-singlet-flavour-generator"],
  cites: ["jimbo1986"],
  proofs: ["prf:colour-singlet-invariants"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Promoted from the second paragraph of rem:colour-singlet-flavour-generator-scope (bean qou-o6n0, invariant-subspace half). Lean BraidKnotOctonion/JimboGl3Invariants.lean: invariant_unique and invariants_eq_line, over any field with q ≠ 0 (no genericity needed). Axioms: propext, Classical.choice, Quot.sound. The n-strand extension stays in the remark, argued (bean qou-o6n0).",
    },
  ],
  tags: ["braid-group", "colour", "quantum-group"],
});
