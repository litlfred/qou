import { proof } from "../../schema/builders";

export default proof({
  label: "prf:edge-share-closed-tetrahedron",
  title: "Proof that the trace of the closed tetrahedron forces the edge share one half",
  uses: ["prop:edge-share-closed-tetrahedron"],
  lean: { ref: "qou:QOU.Nuclear.EdgeShareRulesClosedQuartet.closed_tetrahedron_share" },
});
