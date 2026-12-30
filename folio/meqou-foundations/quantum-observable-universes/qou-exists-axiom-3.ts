import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:qou-exists-axiom-3",
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean proof is `hc e` plus a rewrite: `catChern τ c X` is defined as `c (τ.obj X)`, so the statement is that an isomorphism-invariant function agrees on isomorphic objects. Marked trivial after a hand check of the RT-3 blind-audit flag, under the owner ruling of 2026-12-22 and the owner card of 2026-12-29 17:39Z; bean qou-da6d." },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: exists_axiom_3_chern now proves the transport through τ for any isomorphism invariant.) The Lean declaration exists_axiom_3_chern names c_1 = c_2 = 0 for the Chern data of ExistsAxiom3ChernContext as a proposition and does not prove it (the content sibling instead projects Subsingleton(𝟙 ⟶ Ad(A)) from a field of the universe); the vanishing of c_i(τ(Ad(A))) from c_1(Ad(P)) = c_2(Ad(P)) = 0 is not formalised." },
  ],
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Axiom3.exists_axiom_3_chern",
    validation: "trivial",
  },
  title: "Vanishing categorical Chern classes for the adjoint bundle",
  tags: ["chern-class", "modular-tensor-category", "level", "tilting"],
  uses: [],
  proofs: ["prf:qou-exists-axiom-3"],
  cites: ["reshetikhin1991"],
});
