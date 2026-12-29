import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-exists-axiom-3",
  title: "Proof of axiom 3 (Chern classes) for QOU existence",
  uses: ["lem:qou-exists-axiom-3"],
  cites: ["reshetikhin1991", "andersen1992"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `exists_axiom_3_chern` proves the transport for any functor $\\tau$ and any isomorphism invariant $c$: $\\tau(\\mathrm{Ad}(A)) \\cong \\mathrm{Ad}(P)$ gives $c(\\mathrm{Ad}(A)) = c(\\mathrm{Ad}(P))$, and the two vanish together. That Chern classes are isomorphism invariants is the cited input." },
  ],
});
