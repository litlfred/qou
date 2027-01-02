import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-exclusion-symmetric-character-ratio",
  renamedFrom: ["prop:cp-character-ratio-writhe", "conj:cp-violation-spectral-form"],
  title: "The exclusion-to-symmetric character ratio of a braid depends only on its length and writhe",
  lean: {
    ref: "qou:QOU.Observations.CPWritheRatio.writhe_ratio_every_item",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:braid-exclusion-symmetric-character-ratio"],
  tags: ["exclusion-channel", "writhe", "one-dimensional-character", "hecke-algebra", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Observations.CPWritheRatio.writhe_ratio_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
  ],
});
