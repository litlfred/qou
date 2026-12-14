import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fold-level-ladder-scaling",
  title: "Fold layers, the Pauli ladder spacing and the second difference",
  lean: { ref: "qou:QOU.Nuclear.FoldLevelLadder.fold_level_ladder_scaling" },
  uses: ["conj:pauli-ladder-fermi-spacing"],
  tags: ["nuclear-binding", "symmetry-energy", "fold-level", "casimir"],
});
