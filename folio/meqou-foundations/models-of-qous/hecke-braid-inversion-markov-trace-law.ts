import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-braid-inversion-markov-trace-law",
  renamedFrom: ["prop:cpt-d6-d7-d8-closure", "conj:cpt-d6-d7-d8-closure"],
  title: "Braid inversion preserves normalised Markov traces with $(q, \\mu)$ exchanged for $(q^{-1}, \\mu^{-1})$",
  lean: {
    ref: "qou:QOU.IwahoriHecke.MarkovTraceSymmetries.cpt_every_item",
    validation: "leanok",
  },
  uses: ["def:bar-involution"],
  proofs: ["prf:hecke-braid-inversion-markov-trace-law"],
  cites: ["wigner1937", "jones1987", "kassel1995"],
  tags: ["discrete-symmetry", "markov-trace", "braid-inversion", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.IwahoriHecke.MarkovTraceSymmetries.cpt_every_item (HeckeTemperleyLieb/MarkovTraceCptEveryItem.lean); before, it named normalised_qcpt_law only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
  ],
});
