import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:qou-exists-axiom-3",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: exists_axiom_3_chern now proves the transport through τ for any isomorphism invariant.) The Lean declaration exists_axiom_3_chern names c_1 = c_2 = 0 for the Chern data of ExistsAxiom3ChernContext as a proposition and does not prove it (the content sibling instead projects Subsingleton(𝟙 ⟶ Ad(A)) from a field of the universe); the vanishing of c_i(τ(Ad(A))) from c_1(Ad(P)) = c_2(Ad(P)) = 0 is not formalised." },
  ],
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Axiom3.exists_axiom_3_chern",
    validation: "not_checked",
  },
  title: "Axiom W4 — vanishing categorical Chern classes for the adjoint bundle",
  tags: ["chern-class", "modular-tensor-category", "level", "tilting"],
  uses: [],
  proofs: ["prf:qou-exists-axiom-3"],
  cites: ["reshetikhin1991"],
});
