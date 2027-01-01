import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-element-identities",
  title: "Transfer-element identities in the Hecke algebra",
  lean: { ref: "qou:QOU.DynamicsOfTheVacuum.TransferElements.transfer_element_identities" },
  uses: ["prop:hecke-relations-from-braiding", "prop:transfer-matrix-difference-equation"],
  tags: ["transfer-matrix", "hecke-algebra", "identity", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean: `QOU.DynamicsOfTheVacuum.TransferElements.transfer_element_identities` (sibling `.lean`, any commutative ring $R$ and any $R$-algebra, $q$ a unit, no Matrix, no sorry; axioms propext, Classical.choice, Quot.sound). Vol I plan, Dynamics of the vacuum, hub 5: the algebra-level counterpart of prop:hecke-transfer-matrix-identities." },
  ],
});
