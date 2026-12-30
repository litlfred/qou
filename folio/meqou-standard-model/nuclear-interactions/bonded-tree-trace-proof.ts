import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bonded-tree-trace",
  of: "prop:bonded-tree-trace",
  title: "Proof: A nucleus whose bonds form a tree has the same trace for every routing of the bonds",
  uses: ["prop:bonded-tree-trace"],
  lean: { ref: "qou:QOU.Nuclear.BondedNucleusElement.bonded_tree_every_item" },
});
