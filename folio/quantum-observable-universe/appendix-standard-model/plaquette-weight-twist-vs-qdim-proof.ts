import { proof } from "../../schema/builders";

export default proof({
  label: "prf:plaquette-weight-twist-vs-qdim",
  of: "prop:plaquette-weight-twist-vs-qdim",
  title: "Proof of the ribbon-twist weight and the quantum-dimension degree pick the same leading surfaces",
  lean: { ref: "qou:QOU.StandardModel.ColourPlaquetteWeightBridge.natDegree_qdim" },
  uses: ["prop:plaquette-weight-twist-vs-qdim"],
});
