import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-pochhammer-todd-series",
  renamedFrom: ["prop:q-pochhammer-todd-expansion"],
  title: "Formal Bernoulli--Todd expansion of the $q$-Pochhammer logarithm over a $\\mathbb{Q}$-algebra",
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.todd_expansion_every_item", validation: "not_checked" },
  proofs: ["prf:q-pochhammer-todd-series"],
  uses: [],
  cites: ["zagier-dilogarithm"],
  tags: ["dilogarithm", "bernoulli-numbers", "todd-series", "formal-power-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.ToddDilogExpansion.todd_expansion_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
  ],
});
