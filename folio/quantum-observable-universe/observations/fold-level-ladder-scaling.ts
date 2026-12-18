import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fold-level-ladder-scaling",
  title: "Fold layers, the Pauli ladder spacing and the second difference",
  lean: { ref: "qou:QOU.Nuclear.FoldLevelLadder.fold_level_ladder_scaling" },
  uses: ["conj:pauli-ladder-fermi-spacing"],
  tags: ["nuclear-binding", "symmetry-energy", "fold-level", "casimir"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Readings as Lean classes with no instance: `UniformLayerSpacing` ($\\omega$ fixed), `FermiGasSpacing` ($\\omega\\,(n+2)$ fixed)." },
  ],
});
