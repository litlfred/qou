import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-coend",
  title: "$\\mathcal{O}_q(SU(2))$ is the coend of the fundamental representation",
  lean: { ref: "qou:Coproduct.oq_su2_coend",
    validation: "not_checked",
  },
  uses: ["prop:matrix-coefficient-coproducts", "prop:tannaka-krein-reconstruction"],
  proofs: ["prf:oq-su2-coend"],
  tags: ["quantum-group", "tannaka-reconstruction", "coend", "frt", "bialgebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/CompactQuantumMetrics/OqSU2CoendStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/OqSU2FRTCoend.lean (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). Part 1 is coendEquiv, part 2 is coendEquiv_comul, the key step is intertwines_fund_iff; the coend and its bialgebra structure are MathlibExt/TannakaCoendOneObject.lean. No sorry, no axiom; the reconstruction axiom tannaka_krein_reconstruction is not used." },
  ],
});
