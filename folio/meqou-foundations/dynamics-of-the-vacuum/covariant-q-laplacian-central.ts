import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:covariant-q-laplacian-central",
  title: "The covariant $q$-Laplacian commutes with $\\mathcal{U}_q(\\mathfrak{sl}_2)$",
  lean: { ref: "qou:QOU.QuantumGroup.CovariantQLaplacian.laplacian_central_every_item",
    validation: "not_checked",
  },
  uses: ["def:covariant-q-laplacian"],
  proofs: ["prf:covariant-q-laplacian-central"],
  tags: ["laplacian", "casimir", "covariance", "ring-first"],
  cites: ["kassel1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumGroup.CovariantQLaplacian.laplacian_central_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
    { kind: "status", date: "2026-12-18", body: "Lean: `BraidKnotOctonion/QuantumSl2CovariantLaplacianEnd.lean` (`casimir_isEndo`, `IsEndo.commute_casimir`, `commute_casimir_of_mem_adjoin`), any commutative ring and any algebra, no sorry. Owner card 2026-12-18." },
  ],
});
