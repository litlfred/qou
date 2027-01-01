import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-layer-edge-classes",
  of: "prop:closed-layer-edge-classes",
  title: "Proof: The bonds of a closed layer around a tetrahedron",
  uses: ["prop:closed-layer-edge-classes"],
  lean: { ref: "qou:QOU.Nuclear.ClosedLayer.edge_sum_eq_layerEdgeEnergy" },
});
