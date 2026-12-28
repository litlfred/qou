import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uq-sl2-normal-form",
  title: "Normal form for $\\mathcal{U}_q(\\mathfrak{su}(2))$ over a commutative ring",
  lean: { ref: "qou:QOU.UqSl2.uq_sl2_normal_form",
    validation: "not_checked",
  },
  uses: ["prop:uq-sl2-bialgebra", "prop:q-casimir-centre"],
  proofs: ["prf:uq-sl2-normal-form"],
  tags: ["quantum-group", "normal-form", "generalized-weyl-algebra", "pbw-basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/CompactQuantumMetrics/UqSl2Statements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/UqSl2Center.lean (bean qou-658f, owner's tap 2026-12-25 \"Only the U_q(sl2) pair first\"). The statement is normalForm with cartan_injective; the module has no sorry and no axiom. Its centre theorem (center_eq_iff) is the general-c form of prop:q-casimir-centre, which keeps its own Lean link." },
  ],
});
