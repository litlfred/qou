import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:fold-level-ladder-scaling",
  label: "rem:fold-level-ladder-how-it-fits",
  title: "The Fermi gas, the fold ladder and the Casimir together",
  tags: ["nuclear-binding", "symmetry-energy", "fold-level", "interpretation"],
  uses: ["meqou-standard-model:prop:fold-level-ladder-scaling", "meqou-standard-model:conj:pauli-ladder-fermi-spacing"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): FoldLevelLadder.lean" },
  ],
});
