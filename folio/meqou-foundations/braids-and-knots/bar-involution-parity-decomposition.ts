import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:bar-involution-parity-decomposition",
  lean: {
    ref: "qou:QOU.Mass.parity_decomposition_every_item",
    validation: "validated",
  },
  title: "Even/odd decomposition under a linear involution",
  uses: ["def:bar-involution"],
  proofs: ["prf:bar-involution-parity-decomposition"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Mass.parity_decomposition_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
  ],
});
