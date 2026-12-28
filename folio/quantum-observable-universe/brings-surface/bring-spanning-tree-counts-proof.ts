import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-spanning-tree-counts",
  title: "Proof of the spanning-tree counts of the Bring map and its dual",
  lean: { ref: "qou:QOU.Brings.SpanningTreeCount.spanning_trees_every_item" },
  uses: ["prop:bring-spanning-tree-counts"],
  citedSteps: [{ cite: "biggs1993", locator: "Ch. 6" }],
});
