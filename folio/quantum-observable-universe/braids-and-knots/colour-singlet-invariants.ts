import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-singlet-invariants",
  title: "The colour singlets of $V^{\\otimes 3}$ are exactly the $U_q(\\mathfrak{gl}_3)$-invariants",
  lean: {
    ref: "qou:QOU.Braiding.JimboGl3Invariants.singlet_every_item",
    validation: "not_checked",
  },
  uses: ["prop:colour-singlet-flavour-generator"],
  cites: ["jimbo1986"],
  proofs: ["prf:colour-singlet-invariants"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Braiding.JimboGl3Invariants.singlet_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21242." },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Promoted from the second paragraph of rem:colour-singlet-flavour-generator-scope (bean qou-o6n0, invariant-subspace half). Lean BraidKnotOctonion/JimboGl3Invariants.lean (namespace QOU.Braiding.JimboGl3Invariants): eps_invariant, invariant_unique and invariants_eq_line, over any commutative ring with q·qi = 1 (no genericity needed); the operators DE3R, DF3R, epsR are JimboGl3Singlet's DE3, DF3, eps with q⁻¹ written qi. Axioms: propext, Classical.choice, Quot.sound. The n-strand extension stays in the remark, argued (bean qou-o6n0).",
    },
  ],
  tags: ["braid-group", "colour", "quantum-group"],
});
